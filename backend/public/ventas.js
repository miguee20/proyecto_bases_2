let productosVenta = [];

async function cargarDatosVenta() {
  const token = localStorage.getItem('token');
  
  // Cargar clientes
  const clientesResponse = await fetch('http://172.20.10.2:5000/api/clientes', {
    headers: { 'Authorization': 'Bearer ' + token }
  });
  const clientes = await clientesResponse.json();
  
  const selectCliente = document.getElementById('clienteVenta');
  selectCliente.innerHTML = '<option value="">Seleccione un cliente</option>';
  clientes.forEach(cliente => {
    const option = document.createElement('option');
    option.value = cliente.id_cliente;
    option.textContent = `${cliente.nombre} ${cliente.apellido}`;
    selectCliente.appendChild(option);
  });
  
  // Cargar productos
  const productosResponse = await fetch('http://172.20.10.2:5000/api/productos', {
    headers: { 'Authorization': 'Bearer ' + token }
  });
  const productos = await productosResponse.json();
  
  const selectProducto = document.getElementById('productoVenta');
  selectProducto.innerHTML = '<option value="">Seleccione un producto</option>';
  productos.forEach(producto => {
    const option = document.createElement('option');
    option.value = producto.id_producto;
    option.textContent = `${producto.nombre} - Q${producto.precio}`;
    option.setAttribute('data-precio', producto.precio);
    selectProducto.appendChild(option);
  });
}


// Modal de transacción
function mostrarModalTransaccion(mensaje) {
    let modal = document.getElementById('modal-transaccion-venta');
    if (!modal) {
        modal = document.createElement('div');
        modal.id = 'modal-transaccion-venta';
        modal.style.cssText = `
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.8);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 10000;
            color: white;
            font-family: Arial, sans-serif;
        `;
        
        modal.innerHTML = `
            <div style="background: #2c3e50; padding: 30px; border-radius: 10px; text-align: center; max-width: 400px;">
                <div class="spinner" style="border: 5px solid #f3f3f3; border-top: 5px solid #3498db; border-radius: 50%; width: 50px; height: 50px; animation: spin 1s linear infinite; margin: 0 auto 20px;"></div>
                <h3 style="margin: 0 0 15px; color: #ecf0f1;">Procesando Transacción</h3>
                <p id="transaccion-mensaje-venta" style="margin: 0; color: #bdc3c7;">${mensaje}</p>
            </div>
            <style>
                @keyframes spin {
                    0% { transform: rotate(0deg); }
                    100% { transform: rotate(360deg); }
                }
            </style>
        `;
        document.body.appendChild(modal);
    } else {
        modal.style.display = 'flex';
        document.getElementById('transaccion-mensaje-venta').textContent = mensaje;
    }
}

function actualizarMensajeTransaccion(mensaje) {
    const mensajeElement = document.getElementById('transaccion-mensaje-venta');
    if (mensajeElement) {
        mensajeElement.textContent = mensaje;
    }
}

function ocultarModalTransaccion() {
    const modal = document.getElementById('modal-transaccion-venta');
    if (modal) {
        modal.style.display = 'none';
    }
}

// Agregar producto a la venta actual
function agregarProductoAVenta() {
  const id_producto = document.getElementById('productoVenta').value;
  const nombreProducto = document.getElementById('productoVenta').selectedOptions[0].text;
  const cantidad = parseInt(document.getElementById('cantidadVenta').value);
  const precio = parseFloat(document.getElementById('productoVenta').selectedOptions[0].getAttribute('data-precio'));

  if (!id_producto || isNaN(cantidad) || cantidad <= 0 || isNaN(precio)) {
    return alert('Complete correctamente los campos del producto');
  }

  const subtotal = cantidad * precio;

  const index = productosVenta.findIndex(p => p.id_producto === parseInt(id_producto));
  
  if (index !== -1) {
    productosVenta[index].cantidad += cantidad;
    productosVenta[index].subtotal = productosVenta[index].cantidad * precio;
  } else {
    productosVenta.push({
      id_producto: parseInt(id_producto),
      nombre: nombreProducto,
      cantidad,
      precio_unitario: precio,
      subtotal
    });
  }

  mostrarProductosVenta();
  document.getElementById('cantidadVenta').value = '';
}

// Mostrar productos en la venta actual
function mostrarProductosVenta() {
  const tbody = document.getElementById('detalle-venta-body');
  tbody.innerHTML = '';
  let granTotal = 0;

  productosVenta.forEach((prod, index) => {
    const tr = document.createElement('tr');
    tr.innerHTML = `
      <td>${prod.nombre}</td>
      <td>${prod.cantidad}</td>
      <td>Q${prod.precio_unitario.toFixed(2)}</td>
      <td>Q${prod.subtotal.toFixed(2)}</td>
      <td><button onclick="eliminarProductoVenta(${index})" style="color: red;">Eliminar</button></td>
    `;
    tbody.appendChild(tr);
    granTotal += prod.subtotal;
  });

  // Actualizar total general
  const totalElement = document.getElementById('total-venta');
  if (totalElement) {
    totalElement.textContent = `Q${granTotal.toFixed(2)}`;
  }
}

// Eliminar producto de la venta actual
function eliminarProductoVenta(index) {
  productosVenta.splice(index, 1);
  mostrarProductosVenta();
}

// Guardar la venta con indicador de transacción
async function guardarVenta() {
  const id_cliente = document.getElementById('clienteVenta').value;

  if (!id_cliente) {
    alert('Seleccione un cliente');
    return;
  }

  if (productosVenta.length === 0) {
    alert('Agregue al menos un producto a la venta');
    return;
  }

  const token = localStorage.getItem('token');

  // Mostrar modal de transacción
  mostrarModalTransaccion('Iniciando proceso de venta...');

  try {
    actualizarMensajeTransaccion('Conectando con el servidor...');

    const response = await fetch('http://172.20.10.2:5000/api/ventas', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ' + token
      },
      body: JSON.stringify({
        id_cliente,
        productos: productosVenta.map(p => ({
          id_producto: p.id_producto,
          cantidad: p.cantidad,
          precio_unitario: p.precio_unitario
        }))
      })
    });

    if (!response.ok) {
      const errorText = await response.text();
      throw new Error(errorText || 'Error al registrar la venta');
    }

    const data = await response.json();
    
    // Simular pasos de la transacción para demostración visual
    actualizarMensajeTransaccion('Procesando productos...');
    await new Promise(resolve => setTimeout(resolve, 1000));
    
    actualizarMensajeTransaccion('Actualizando inventario...');
    await new Promise(resolve => setTimeout(resolve, 800));
    
    actualizarMensajeTransaccion('Finalizando transacción...');
    await new Promise(resolve => setTimeout(resolve, 600));
    
    actualizarMensajeTransaccion('¡Transacción completada con éxito!');
    await new Promise(resolve => setTimeout(resolve, 1000));

    ocultarModalTransaccion();
    
    mostrarResumenTransaccion(data);
    
    limpiarFormularioVenta();
    cargarVentas();
    
  } catch (error) {
    console.error(error);
    actualizarMensajeTransaccion('Error: ' + error.message);
    await new Promise(resolve => setTimeout(resolve, 2000));
    ocultarModalTransaccion();
    alert('Error al registrar la venta: ' + error.message);
  }
}
function mostrarResumenTransaccion(resultado) {
    const resumen = `
        <div style="padding: 20px; background: #d4edda; color: #155724; border-radius: 5px; margin: 20px 0; border-left: 4px solid #28a745;">
            <h3 style="margin-top: 0; color: #155724;">✅ Transacción Completada</h3>
            <p><strong>ID de Venta:</strong> ${resultado.id_venta}</p>
            <p><strong>Total:</strong> Q${resultado.total.toFixed(2)}</p>
            <p><strong>Productos procesados:</strong> ${productosVenta.length}</p>
            <p><strong>Hora de transacción:</strong> ${new Date().toLocaleTimeString()}</p>
            <p><strong>Estado:</strong> <span style="color: #28a745; font-weight: bold;">TRANSACCIÓN EXITOSA</span></p>
        </div>
    `;
    
    const seccionVentas = document.getElementById('seccion-ventas');
    const existingResumen = document.getElementById('resumen-transaccion');
    
    if (existingResumen) {
        existingResumen.remove();
    }
    
    const div = document.createElement('div');
    div.id = 'resumen-transaccion';
    div.innerHTML = resumen;
    seccionVentas.insertBefore(div, seccionVentas.firstChild);
    
    // Remover automáticamente después de 10 segundos
    setTimeout(() => {
        if (document.getElementById('resumen-transaccion')) {
            document.getElementById('resumen-transaccion').remove();
        }
    }, 10000);
}

async function cargarVentas() {
  const token = localStorage.getItem('token');
  
  try {
    const response = await fetch('http://172.20.10.2:5000/api/ventas', {
      headers: { 'Authorization': 'Bearer ' + token }
    });
    
    if (!response.ok) throw new Error('Error al cargar ventas');
    
    const ventas = await response.json();
    const tbody = document.getElementById('tablaVentas').querySelector('tbody');
    tbody.innerHTML = '';
    
    ventas.forEach(venta => {
      const tr = document.createElement('tr');
      
      // CONVERTIR total A NÚMERO
      const totalNumerico = Number(venta.total);
      
      tr.innerHTML = `
        <td>${venta.id_venta}</td>
        <td>${venta.nombre_cliente} ${venta.apellido_cliente}</td>
        <td>${venta.productos || '—'}</td>
        <td>Q${totalNumerico.toFixed(2)}</td>
        <td>${new Date(venta.fecha).toLocaleDateString()}</td>
      <td>
        <button onclick="verDetalleVenta(${venta.id_venta})" style="background-color: #3498db; color: white; padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; margin-right: 5px;">Ver Detalle</button>
        <button onclick="eliminarVenta(${venta.id_venta})" style="background-color: #e74c3c; color: white; padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer;">Eliminar</button>
      </td>
      `;
      tbody.appendChild(tr);
    });
    
  } catch (error) {
    console.error('Error al cargar ventas:', error);
    alert('Error al cargar el historial de ventas');
  }
}
async function verDetalleVenta(id_venta) {
  const token = localStorage.getItem('token');
  
  try {
    const response = await fetch(`http://172.20.10.2:5000/api/ventas/${id_venta}`, {
      headers: { 'Authorization': 'Bearer ' + token }
    });
    
    if (!response.ok) throw new Error('Error al cargar detalle de venta');
    
    const ventaDetalle = await response.json();
    
    mostrarModalDetalleVenta(ventaDetalle);
    
  } catch (error) {
    console.error('Error al cargar detalle de venta:', error);
    alert('Error al cargar el detalle de la venta');
  }
}

// Función para mostrar modal con detalles de venta
function mostrarModalDetalleVenta(ventaDetalle) {
  let contenido = `
    <div style="padding: 20px;">
      <h3>Detalle de Venta #${ventaDetalle.venta.id_venta}</h3>
      <p><strong>Fecha:</strong> ${new Date(ventaDetalle.venta.fecha).toLocaleDateString()}</p>
      <p><strong>Cliente:</strong> ${ventaDetalle.venta.cliente}</p>
      <p><strong>Total:</strong> Q${Number(ventaDetalle.venta.total).toFixed(2)}</p>
      
      <h4>Productos:</h4>
      <table style="width: 100%; border-collapse: collapse; margin-top: 10px;">
        <thead>
          <tr style="background-color: #f0f0f0;">
            <th style="padding: 8px; border: 1px solid #ddd;">Producto</th>
            <th style="padding: 8px; border: 1px solid #ddd;">Cantidad</th>
            <th style="padding: 8px; border: 1px solid #ddd;">Precio Unitario</th>
            <th style="padding: 8px; border: 1px solid #ddd;">Subtotal</th>
          </tr>
        </thead>
        <tbody>
  `;
  
  ventaDetalle.productos.forEach(producto => {
    contenido += `
      <tr>
        <td style="padding: 8px; border: 1px solid #ddd;">${producto.nombre}</td>
        <td style="padding: 8px; border: 1px solid #ddd;">${producto.cantidad}</td>
        <td style="padding: 8px; border: 1px solid #ddd;">Q${Number(producto.precio_unitario).toFixed(2)}</td>
        <td style="padding: 8px; border: 1px solid #ddd;">Q${Number(producto.subtotal).toFixed(2)}</td>
      </tr>
    `;
  });
  
  contenido += `
        </tbody>
      </table>
      <div style="margin-top: 20px; text-align: center;">
        <button onclick="cerrarModalDetalle()" style="background-color: #e74c3c; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer;">Cerrar</button>
      </div>
    </div>
  `;
  
  // Crear y mostrar modal
  const modal = document.createElement('div');
  modal.id = 'modal-detalle-venta';
  modal.style.cssText = `
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0,0,0,0.7);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 1000;
  `;
  
  const modalContent = document.createElement('div');
  modalContent.style.cssText = `
    background: white;
    padding: 0;
    border-radius: 10px;
    max-width: 600px;
    width: 90%;
    max-height: 80vh;
    overflow-y: auto;
  `;
  modalContent.innerHTML = contenido;
  
  modal.appendChild(modalContent);
  document.body.appendChild(modal);
  
  // Cerrar modal al hacer clic fuera del contenido
  modal.addEventListener('click', (e) => {
    if (e.target === modal) {
      cerrarModalDetalle();
    }
  });
}

function cerrarModalDetalle() {
  const modal = document.getElementById('modal-detalle-venta');
  if (modal) {
    document.body.removeChild(modal);
  }
}

async function eliminarVenta(id_venta) {
  if (!confirm('¿Estás seguro de que quieres eliminar esta venta?')) {
    return;
  }
  
  const token = localStorage.getItem('token');
  
  try {
    const response = await fetch(`http://172.20.10.2:5000/api/ventas/${id_venta}`, {
      method: 'DELETE',
      headers: { 'Authorization': 'Bearer ' + token }
    });
    
    if (!response.ok) {
      const errorText = await response.text();
      throw new Error(errorText || 'Error al eliminar la venta');
    }
    
    const result = await response.json();
    alert(result.mensaje || 'Venta eliminada correctamente');
    
    cargarVentas();
    
  } catch (error) {
    console.error('Error al eliminar venta:', error);
    alert('Error al eliminar la venta: ' + error.message);
  }
}

async function cargarBitacoraVentas() {
  const token = localStorage.getItem('token');
  
  try {
    const response = await fetch('http://172.20.10.2:5000/api/ventas/bitacora/transacciones?limite=20', {
      headers: { 'Authorization': 'Bearer ' + token }
    });
    
    if (!response.ok) throw new Error('Error al cargar bitácora de ventas');
    
    const bitacora = await response.json();
    
    // Crear modal para mostrar la bitácora
    const modal = document.createElement('div');
    modal.id = 'modal-bitacora-ventas';
    modal.style.cssText = `
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background-color: rgba(0,0,0,0.6); /* Fondo semitransparente */
      display: flex;
      justify-content: center;
      align-items: center;
      z-index: 10000;
      font-family: Arial, sans-serif;
    `;
    
      let html = `
        <div style="background: white; padding: 25px; border-radius: 12px; 
                    max-width: 90%; max-height: 80%; 
                    overflow-y: auto; /* scroll vertical */
                    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
                    border: 3px solid #e2a5d9;">
        <div style="display: flex; justify-content: space-between; 
                    align-items: center; margin-bottom: 15px;">
          <h3 style="margin: 0; color: #8e44ad;">📒 Bitácora de Transacciones</h3>
          <button onclick="cerrarModalBitacora()" 
                  style="background: #e74c3c; color: white; border: none; 
                         padding: 6px 12px; border-radius: 5px; cursor: pointer;">
            Cerrar
          </button>
        </div>
    `;
    
    if (bitacora.length === 0) {
      html += '<p style="color: #555;">No hay registros en la bitácora de transacciones</p>';
    } else {
      html += `
        <div style="overflow-x: auto; max-height: 400px; overflow-y: auto;">
          <table style="width: 100%; border-collapse: collapse;">

            <thead>
              <tr style="background-color: #8e44ad; color: black;">
                <th style="padding: 10px; border: 1px solid #ccc; text-align: left;">Fecha/Hora</th>
                <th style="padding: 10px; border: 1px solid #ccc; text-align: left;">Operación</th>
                <th style="padding: 10px; border: 1px solid #ccc; text-align: left;">ID Venta</th>
                <th style="padding: 10px; border: 1px solid #ccc; text-align: left;">Estado</th>
                <th style="padding: 10px; border: 1px solid #ccc; text-align: left;">Descripción</th>
              </tr>
            </thead>
            <tbody>
      `;
      
      bitacora.forEach(registro => {
        const fecha = new Date(registro.fecha_hora).toLocaleString();
        const estadoColor = registro.estado === 'completada' ? '#28a745' : 
                           registro.estado === 'en_proceso' ? '#f39c12' : '#dc3545';
        
        html += `
          <tr style="background-color: rgba(0,0,0,0.03);">
            <td style="padding: 8px; border: 1px solid #ddd;">${fecha}</td>
            <td style="padding: 8px; border: 1px solid #ddd;">${registro.tipo_operacion}</td>
            <td style="padding: 8px; border: 1px solid #ddd;">${registro.id_venta || 'N/A'}</td>
            <td style="padding: 8px; border: 1px solid #ddd; color: ${estadoColor}; font-weight: bold;">${registro.estado}</td>
            <td style="padding: 8px; border: 1px solid #ddd;">${registro.descripcion}</td>
          </tr>
        `;
      });
      
      html += `
            </tbody>
          </table>
        </div>
      `;
    }
    
    html += '</div>';
    modal.innerHTML = html;

    const existingModal = document.getElementById('modal-bitacora-ventas');
    if (existingModal) {
      document.body.removeChild(existingModal);
    }
    
    document.body.appendChild(modal);
    
  } catch (error) {
    console.error('Error al cargar bitácora de ventas:', error);
    alert('Error al cargar la bitácora: ' + error.message);
  }
}

function cerrarModalBitacora() {
  const modal = document.getElementById('modal-bitacora-ventas');
  if (modal) {
    document.body.removeChild(modal);
  }
}

function limpiarFormularioVenta() {
  productosVenta = [];
  mostrarProductosVenta();
  document.getElementById('clienteVenta').value = '';
  document.getElementById('productoVenta').value = '';
  document.getElementById('cantidadVenta').value = '';
  document.getElementById('fechaVenta').value = '';
}

// Mostrar formulario de venta
function mostrarFormularioVenta() {
  document.getElementById('formVenta').style.display = 'block';
  cargarDatosVenta();
}

