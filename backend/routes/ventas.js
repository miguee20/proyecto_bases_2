const express = require('express');
const router = express.Router();
const { verificarToken } = require('../middlewares/auth');
const {
  registrarVenta,
  obtenerVentas,
  eliminarVenta,
  editarVenta,
  obtenerVentaPorId,
  obtenerBitacoraVentas
} = require('../controllers/ventasController');

// Middleware para log de transacciones
router.use((req, res, next) => {
  console.log(`[${new Date().toISOString()}] Transacción de venta solicitada por: ${req.usuario?.nombre_usuario || 'Anónimo'}`);
  next();
});

// CRUD para ventas
router.get('/', verificarToken, obtenerVentas);
router.post('/', verificarToken, registrarVenta);
router.delete('/:id', verificarToken, eliminarVenta);
router.put('/:id', verificarToken, editarVenta);
router.get('/:id', verificarToken, obtenerVentaPorId);

// Nueva ruta para bitácora de transacciones de ventas
router.get('/bitacora/transacciones', verificarToken, obtenerBitacoraVentas);

module.exports = router;