// backend/utils/backupSystem.js
const { exec } = require('child_process');
const fs = require('fs');
const path = require('path');
const db = require('../config/db');

class BackupSystem {
    constructor() {
        this.backupDir = path.join(__dirname, '../../backups');
        this.ensureBackupDirectory();
    }

    ensureBackupDirectory() {
        if (!fs.existsSync(this.backupDir)) {
            fs.mkdirSync(this.backupDir, { recursive: true });
        }
    }

    // Backup completo de toda la base de datos
    fullBackup() {
        const timestamp = new Date().toISOString().replace(/[:.]/g, '-');
        const filename = `backup-completo-${timestamp}.sql`;
        const filepath = path.join(this.backupDir, filename);

        const command = `mysqldump -u ${process.env.DB_USER} -p${process.env.DB_PASSWORD} -h ${process.env.DB_HOST} -P ${process.env.DB_PORT} ${process.env.DB_NAME} > ${filepath}`;

        return new Promise((resolve, reject) => {
            exec(command, (error, stdout, stderr) => {
                if (error) {
                    this.logBackup('ERROR', 'Backup completo fallido', error.message);
                    reject(error);
                } else {
                    this.logBackup('SUCCESS', 'Backup completo exitoso', filename);
                    resolve(filepath);
                }
            });
        });
    }

    // Backup incremental (solo tablas críticas)
    incrementalBackup() {
        const timestamp = new Date().toISOString().replace(/[:.]/g, '-');
        const filename = `backup-incremental-${timestamp}.sql`;
        const filepath = path.join(this.backupDir, filename);

        // Backup de tablas que cambian frecuentemente
        const command = `mysqldump -u ${process.env.DB_USER} -p${process.env.DB_PASSWORD} -h ${process.env.DB_HOST} -P ${process.env.DB_PORT} ${process.env.DB_NAME} venta detalle_venta compra producto historial_stock proveedor usuario cliente > ${filepath}`;

        return new Promise((resolve, reject) => {
            exec(command, (error, stdout, stderr) => {
                if (error) {
                    this.logBackup('ERROR', 'Backup incremental fallido', error.message);
                    reject(error);
                } else {
                    this.logBackup('SUCCESS', 'Backup incremental exitoso', filename);
                    resolve(filepath);
                }
            });
        });
    }

    // Restaurar backup
    restoreBackup(backupFile) {
        const command = `mysql -u ${process.env.DB_USER} -p${process.env.DB_PASSWORD} -h ${process.env.DB_HOST} -P ${process.env.DB_PORT} ${process.env.DB_NAME} < ${backupFile}`;

        return new Promise((resolve, reject) => {
            exec(command, (error, stdout, stderr) => {
                if (error) {
                    this.logBackup('ERROR', 'Restauración fallida', error.message);
                    reject(error);
                } else {
                    this.logBackup('SUCCESS', 'Restauración exitosa', backupFile);
                    resolve();
                }
            });
        });
    }

    logBackup(type, operation, details) {
        const logEntry = {
            timestamp: new Date(),
            type,
            operation,
            details
        };

        // Guardar en archivo de log
        const logFile = path.join(this.backupDir, 'backup-log.json');
        let logs = [];
        
        if (fs.existsSync(logFile)) {
            logs = JSON.parse(fs.readFileSync(logFile, 'utf8'));
        }
        
        logs.push(logEntry);
        fs.writeFileSync(logFile, JSON.stringify(logs, null, 2));

        // También registrar en la bitácora de la base de datos
        db.query(
            'INSERT INTO bitacora (tipo_operacion, tabla_afectada, usuario, descripcion) VALUES (?, ?, ?, ?)',
            ['BACKUP', 'sistema', 'Sistema', `${operation}: ${details}`],
            (error) => {
                if (error) console.error('Error al registrar en bitácora:', error);
            }
        );
    }

    // Listar backups disponibles
    listBackups() {
        try {
            const files = fs.readdirSync(this.backupDir)
                .filter(file => file.endsWith('.sql'))
                .map(file => {
                    const filePath = path.join(this.backupDir, file);
                    const stats = fs.statSync(filePath);
                    return {
                        nombre: file,
                        tamaño: stats.size,
                        fecha: stats.mtime,
                        ruta: filePath
                    };
                })
                .sort((a, b) => b.fecha - a.fecha); // Ordenar por fecha descendente

            return files;
        } catch (error) {
            console.error('Error al listar backups:', error);
            return [];
        }
    }
}

module.exports = BackupSystem;