const db = require('../config/db');

const obtenerTodoElHistorial = (req, res) => {
  const query = 'SELECT * FROM historial_stock ORDER BY fecha DESC';
  
  db.query(query, (error, results) => {
    if (error) {
      console.error('Error al obtener el historial:', error);
      return res.status(500).json({ 
        mensaje: 'Error al obtener el historial',
        error: error.message 
      });
    }
    res.json(results);
  });
};

module.exports = {
  obtenerTodoElHistorial
};