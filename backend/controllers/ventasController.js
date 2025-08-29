const db = require('../config/db');

// Obtener métodos de pago (no usado)
function obtenerMetodosPago(req, res) {
  db.query('SELECT * FROM metodo_pago', (error, result) => {
    if (error) {
      console.error('Error detallado:', error);
      return res.status(500).json({
        mensaje: 'Error al obtener métodos de pago',
        error: error.message
      });
    }
    res.json(result);
  });
}

// Función para registrar en bitácora de transacciones de ventas
const registrarBitacoraVenta = (tipo_operacion, id_venta, id_usuario, descripcion, estado, detalles = null) => {
  return new Promise((resolve) => {
    db.query(
      'INSERT INTO bitacora_transacciones_ventas (tipo_operacion, id_venta, id_usuario, descripcion, estado, detalles) VALUES (?, ?, ?, ?, ?, ?)',
      [tipo_operacion, id_venta, id_usuario, descripcion, estado, detalles],
      (error) => {
        if (error) {
          console.error('Error al registrar en bitácora de ventas:', error);
        }
        resolve();
      }
    );
  });
};

// Crear una venta con transacción 
const registrarVenta = (req, res) => {
  console.log('Datos recibidos en registrarVenta:', req.body);
  const { id_cliente, productos, id_empleado = 1, id_sucursal = 1, id_metodo_pago = 1 } = req.body;

  if (!id_cliente || !productos || productos.length === 0) {
    return res.status(400).json({ mensaje: 'Datos incompletos' });
  }

  // Calcular total
  let total = 0;
  productos.forEach(p => {
    total += p.cantidad * p.precio_unitario;
  });
  
  const usuarioId = req.usuario ? req.usuario.id : null;

  // Iniciar transacción
  db.beginTransaction(async (err) => {
    if (err) {
      console.error('Error al iniciar transacción:', err);
      return res.status(500).json({ 
        mensaje: 'Error al iniciar la transacción',
        transaccion: 'fallo-inicio'
      });
    }

    try {
      // Registrar inicio de transacción en bitácora
      await registrarBitacoraVenta(
        'BEGIN', 
        null, 
        usuarioId, 
        'Inicio de transacción de venta', 
        'en_proceso',
        JSON.stringify({ id_cliente, productos, total })
      );

      let ventaId;
      
      // Insertar encabezado de venta
      await new Promise((resolve, reject) => {
        db.query(
          'INSERT INTO venta(fecha, total, id_cliente, id_empleado, id_sucursal, id_metodo_pago, estado) VALUES (CURDATE(), ?, ?, ?, ?, ?, "completada")',
          [total, id_cliente, id_empleado, id_sucursal, id_metodo_pago],
          (error, result) => {
            if (error) reject(error);
            else {
              ventaId = result.insertId;
              resolve();
            }
          }
        );
      });

      // Registrar creación de venta en bitácora
      await registrarBitacoraVenta(
        'INSERT', 
        ventaId, 
        usuarioId, 
        `Encabezado de venta #${ventaId} creado`, 
        'en_proceso'
      );

      // Insertar detalles de venta (SIN ACTUALIZAR STOCK real)
      for (const producto of productos) {
        const subtotal = producto.cantidad * producto.precio_unitario;
        
        // Insertar detalle de venta
        await new Promise((resolve, reject) => {
          db.query(
            'INSERT INTO detalle_venta (id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES (?, ?, ?, ?, ?)',
            [ventaId, producto.id_producto, producto.cantidad, producto.precio_unitario, subtotal],
            (error) => {
              if (error) reject(error);
              else resolve();
            }
          );
        });

        // Registrar detalle de venta en bitácora
        await registrarBitacoraVenta(
          'INSERT_DETALLE', 
          ventaId, 
          usuarioId, 
          `Producto ${producto.id_producto} agregado a venta #${ventaId}`, 
          'en_proceso',
          JSON.stringify({ id_producto: producto.id_producto, cantidad: producto.cantidad, precio: producto.precio_unitario })
        );

        // Registrar movimiento de stock (solo para registro, sin afectar stock real)
        await new Promise((resolve) => {
          db.query(
            'INSERT INTO historial_stock (id_producto, tipo_movimiento, cantidad, observaciones) VALUES (?, "VENTA_REGISTRADA", ?, ?)',
            [producto.id_producto, producto.cantidad, `Venta #${ventaId} (registro sin afectar stock)`],
            (error) => {
              if (error) {
                console.error('Error al registrar en historial_stock:', error);
              }
              resolve();
            }
          );
        });
      }

      // Confirmar transacción
      db.commit(async (err) => {
        if (err) {
          return db.rollback(async () => {
            console.error('Error al hacer commit:', err);
            
            await registrarBitacoraVenta(
              'ROLLBACK', 
              ventaId, 
              usuarioId, 
              `Error al confirmar transacción: ${err.message}`, 
              'fallo',
              JSON.stringify({ error: err.message })
            );

            res.status(500).json({ 
              mensaje: 'Error al confirmar la transacción',
              transaccion: 'fallo-commit'
            });
          });
        }
        
        // Registrar éxito en bitácora
        await registrarBitacoraVenta(
          'COMMIT', 
          ventaId, 
          usuarioId, 
          `Venta #${ventaId} procesada exitosamente - TRANSACCIÓN COMPLETADA`, 
          'completada',
          JSON.stringify({ total, cantidad_productos: productos.length })
        );

        res.status(201).json({ 
          mensaje: 'Venta registrada correctamente',
          id_venta: ventaId,
          total: total,
          transaccion: 'exitosa',
          productos_procesados: productos.length
        });
      });

    } catch (error) {
      db.rollback(async () => {
        console.error('Error en transacción de venta:', error);
        
        await registrarBitacoraVenta(
          'ROLLBACK', 
          null, 
          usuarioId, 
          `Error en transacción de venta: ${error.message} - TRANSACCIÓN CANCELADA`, 
          'fallo',
          JSON.stringify({ error: error.message })
        );

        res.status(500).json({ 
          mensaje: 'Error al registrar la venta: ' + error.message,
          transaccion: 'fallo-transaccion'
        });
      });
    }
  });
};

// Obtener todas las ventas con sus productos
const obtenerVentas = (req, res) => {
  db.query(`
    SELECT 
      v.id_venta, 
      v.fecha, 
      v.total,
      c.nombre AS nombre_cliente,
      c.apellido AS apellido_cliente,
      GROUP_CONCAT(CONCAT(p.nombre, ' (x', dv.cantidad, ')') SEPARATOR ', ') AS productos
    FROM venta v
    INNER JOIN cliente c ON v.id_cliente = c.id_cliente
    INNER JOIN detalle_venta dv ON v.id_venta = dv.id_venta
    INNER JOIN producto p ON dv.id_producto = p.id_producto
    GROUP BY v.id_venta, v.fecha, v.total, c.nombre, c.apellido
    ORDER BY v.id_venta DESC
  `, (error, ventas) => {
    if (error) {
      console.error(error);
      return res.status(500).json({ mensaje: 'Error al obtener ventas' });
    }
    res.json(ventas);
  });
};

// Eliminar una venta
const eliminarVenta = (req, res) => {
  const { id } = req.params;
  
  db.beginTransaction((err) => {
    if (err) {
      console.error('Error al iniciar transacción:', err);
      return res.status(500).json({ mensaje: 'Error al eliminar la venta' });
    }

    // Primero borrar detalles
    db.query('DELETE FROM detalle_venta WHERE id_venta = ?', [id], (error) => {
      if (error) {
        return db.rollback(() => {
          console.error(error);
          res.status(500).json({ mensaje: 'Error al eliminar los detalles de la venta' });
        });
      }

      // Luego borrar encabezado
      db.query('DELETE FROM venta WHERE id_venta = ?', [id], (error) => {
        if (error) {
          return db.rollback(() => {
            console.error(error);
            res.status(500).json({ mensaje: 'Error al eliminar la venta' });
          });
        }

        db.commit((err) => {
          if (err) {
            return db.rollback(() => {
              console.error(err);
              res.status(500).json({ mensaje: 'Error al confirmar eliminación de la venta' });
            });
          }
          res.json({ mensaje: 'Venta eliminada correctamente' });
        });
      });
    });
  });
};

// Editar una venta
const editarVenta = (req, res) => {
  const { id } = req.params;
  const { id_cliente, productos } = req.body;

  if (!id_cliente || !productos || productos.length === 0) {
    return res.status(400).json({ mensaje: 'Datos incompletos' });
  }

  let total = 0;
  productos.forEach(p => total += p.cantidad * p.precio_unitario);

  db.beginTransaction((err) => {
    if (err) {
      console.error('Error al iniciar transacción:', err);
      return res.status(500).json({ mensaje: 'Error al editar la venta' });
    }

    // Actualizar encabezado
    db.query(
      'UPDATE venta SET id_cliente = ?, total = ? WHERE id_venta = ?',
      [id_cliente, total, id],
      (error) => {
        if (error) {
          return db.rollback(() => {
            console.error(error);
            res.status(500).json({ mensaje: 'Error al actualizar venta' });
          });
        }

        // Borrar detalles antiguos
        db.query('DELETE FROM detalle_venta WHERE id_venta = ?', [id], (error) => {
          if (error) {
            return db.rollback(() => {
              console.error(error);
              res.status(500).json({ mensaje: 'Error al borrar detalles antiguos' });
            });
          }

          // Insertar nuevos detalles
          let detallesInsertados = 0;
          productos.forEach((p) => {
            const subtotal = p.cantidad * p.precio_unitario;

            db.query(
              'INSERT INTO detalle_venta (id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES (?, ?, ?, ?, ?)',
              [id, p.id_producto, p.cantidad, p.precio_unitario, subtotal],
              (error) => {
                if (error) {
                  return db.rollback(() => {
                    console.error(error);
                    res.status(500).json({ mensaje: 'Error al insertar detalle de venta' });
                  });
                }

                detallesInsertados++;
                if (detallesInsertados === productos.length) {
                  db.commit((err) => {
                    if (err) {
                      return db.rollback(() => {
                        console.error(err);
                        res.status(500).json({ mensaje: 'Error al confirmar edición de la venta' });
                      });
                    }
                    res.json({ mensaje: 'Venta actualizada correctamente' });
                  });
                }
              }
            );
          });
        });
      }
    );
  });
};

// Obtener venta por ID
const obtenerVentaPorId = (req, res) => {
  const { id } = req.params;
  
  db.query(
    `SELECT v.id_venta, v.fecha, v.total, v.id_cliente, c.nombre AS cliente
     FROM venta v
     JOIN cliente c ON v.id_cliente = c.id_cliente
     WHERE v.id_venta = ?`,
    [id],
    (error, venta) => {
      if (error) {
        console.error(error);
        return res.status(500).json({ mensaje: 'Error al obtener la venta' });
      }

      db.query(
        `SELECT dv.id_producto, p.nombre, dv.cantidad, dv.precio_unitario, dv.subtotal
         FROM detalle_venta dv
         JOIN producto p ON dv.id_producto = p.id_producto
         WHERE dv.id_venta = ?`,
        [id],
        (error, productos) => {
          if (error) {
            console.error(error);
            return res.status(500).json({ mensaje: 'Error al obtener los productos de la venta' });
          }

          res.json({ venta: venta[0], productos });
        }
      );
    }
  );
};

// Obtener bitácora de transacciones de ventas
const obtenerBitacoraVentas = (req, res) => {
  const { limite = 50 } = req.query;
  
  db.query(
    `SELECT * FROM bitacora_transacciones_ventas 
     ORDER BY fecha_hora DESC 
     LIMIT ?`,
    [parseInt(limite)],
    (error, resultados) => {
      if (error) {
        console.error('Error al obtener bitácora de ventas:', error);
        return res.status(500).json({ mensaje: 'Error al obtener bitácora' });
      }
      res.json(resultados);
    }
  );
};

module.exports = {
  obtenerMetodosPago,
  registrarVenta,
  obtenerVentas,
  eliminarVenta,
  editarVenta,
  obtenerVentaPorId,
  obtenerBitacoraVentas
};
