// backend/routes/backupRoutes.js
const express = require('express');
const router = express.Router();
const fs = require('fs');
const path = require('path');
const BackupSystem = require('../utils/backupSystem');
const { verificarToken, verificarAdmin } = require('../middlewares/auth');
const db = require('../config/db'); 

const backupSystem = new BackupSystem();

// Backup completo
router.post('/completo', verificarToken, verificarAdmin, async (req, res) => {
    try {
        const backupFile = await backupSystem.fullBackup();
        res.json({ 
            mensaje: 'Backup completo realizado exitosamente',
            archivo: path.basename(backupFile)
        });
    } catch (error) {
        res.status(500).json({ mensaje: 'Error al realizar backup', error: error.message });
    }
});

// Backup incremental
router.post('/incremental', verificarToken, verificarAdmin, async (req, res) => {
    try {
        const backupFile = await backupSystem.incrementalBackup();
        res.json({ 
            mensaje: 'Backup incremental realizado exitosamente',
            archivo: path.basename(backupFile)
        });
    } catch (error) {
        res.status(500).json({ mensaje: 'Error al realizar backup', error: error.message });
    }
});

// Listar backups
router.get('/backups', verificarToken, verificarAdmin, (req, res) => {
    try {
        const backups = backupSystem.listBackups();
        res.json(backups);
    } catch (error) {
        res.status(500).json({ mensaje: 'Error al listar backups', error: error.message });
    }
});

// Restaurar backup
router.post('/restaurar', verificarToken, verificarAdmin, async (req, res) => {
    try {
        const { archivo } = req.body;
        const backupPath = path.join(backupSystem.backupDir, archivo);
        
        if (!fs.existsSync(backupPath)) {
            return res.status(404).json({ mensaje: 'Archivo de backup no encontrado' });
        }

        await backupSystem.restoreBackup(backupPath);
        res.json({ mensaje: 'Backup restaurado exitosamente' });
    } catch (error) {
        res.status(500).json({ mensaje: 'Error al restaurar backup', error: error.message });
    }
});

// Obtener bitácora
router.get('/bitacora', verificarToken, verificarAdmin, (req, res) => {
    const { pagina = 1, limite = 50 } = req.query;
    const offset = (pagina - 1) * limite;

    db.query(
        `SELECT * FROM bitacora ORDER BY fecha_hora DESC LIMIT ? OFFSET ?`,
        [parseInt(limite), offset],
        (error, resultados) => {
            if (error) {
                console.error('Error al obtener bitácora:', error);
                return res.status(500).json({ mensaje: 'Error al obtener bitácora' });
            }
            
            db.query('SELECT COUNT(*) as total FROM bitacora', (error, countResult) => {
                if (error) {
                    console.error('Error al contar bitácora:', error);
                    return res.status(500).json({ mensaje: 'Error al contar bitácora' });
                }
                
                res.json({
                    datos: resultados,
                    total: countResult[0].total,
                    pagina: parseInt(pagina),
                    totalPaginas: Math.ceil(countResult[0].total / limite)
                });
            });
        }
    );
});

// Descargar backup
router.get('/descargar/:archivo', verificarToken, verificarAdmin, (req, res) => {
    try {
        const { archivo } = req.params;
        const backupPath = path.join(backupSystem.backupDir, archivo);
        
        if (!fs.existsSync(backupPath)) {
            return res.status(404).json({ mensaje: 'Archivo de backup no encontrado' });
        }

        // Configurar headers para descarga
        res.setHeader('Content-Disposition', `attachment; filename="${archivo}"`);
        res.setHeader('Content-Type', 'application/sql');
        
        // Enviar archivo
        const fileStream = fs.createReadStream(backupPath);
        fileStream.pipe(res);
        
    } catch (error) {
        res.status(500).json({ mensaje: 'Error al descargar backup', error: error.message });
    }
});

module.exports = router;