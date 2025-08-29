const express = require('express');
const router = express.Router();
const { verificarToken } = require('../middlewares/auth');
const { obtenerTodoElHistorial } = require('../controllers/historialController');

router.use(verificarToken);
// Ruta GET para obtener el historial
router.get('/', verificarToken, obtenerTodoElHistorial);

module.exports = router;