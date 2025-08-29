
// ======================= SISTEMA DE BACKUPS ============================
function mostrarSeccionBackups() {
    ocultarTodasLasSecciones();
    document.getElementById('seccion-backups').style.display = 'block';
    cargarBackups();
    cargarBitacora();
}

// Cargar lista de backups
async function cargarBackups() {
    const token = localStorage.getItem('token');
    
    try {
        const response = await fetch('http://172.20.10.2:5000/api/backup/backups', {
            headers: { 'Authorization': 'Bearer ' + token }
        });
        
        if (!response.ok) throw new Error('Error al cargar backups');
        
        const backups = await response.json();
        const select = document.getElementById('selectBackup');
        const lista = document.getElementById('listaBackups');
        
        // Limpiar select y lista
        select.innerHTML = '<option value="">Seleccionar archivo de backup...</option>';
        lista.innerHTML = '';
        
        if (backups.length === 0) {
            lista.innerHTML = '<p style="color: #999; text-align: center; padding: 20px;">No hay backups disponibles</p>';
            return;
        }
        
        // Llenar select y lista
        backups.forEach(backup => {
            // Agregar al select
            const option = document.createElement('option');
            option.value = backup.nombre;
            option.textContent = `${backup.nombre} (${formatearTamaño(backup.tamaño)})`;
            select.appendChild(option);
            
            // Agregar a la lista
            const backupItem = document.createElement('div');
            backupItem.style.cssText = `
                background: rgba(255,255,255,0.1);
                padding: 15px;
                margin-bottom: 10px;
                border-radius: 5px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            `;
            backupItem.innerHTML = `
                <div>
                    <strong style="color: white;">${backup.nombre}</strong>
                    <div style="color: #ddd; font-size: 0.9em; margin-top: 5px;">
                        ${formatearTamaño(backup.tamaño)} • 
                        ${new Date(backup.fecha).toLocaleDateString()} • 
                        ${new Date(backup.fecha).toLocaleTimeString()}
                    </div>
                </div>
                <button onclick="descargarBackup('${backup.nombre}')" 
                        style="background-color: #3498db; color: white; padding: 8px 12px; border: none; border-radius: 3px; cursor: pointer;">
                    ⬇ Descargar
                </button>
            `;
            lista.appendChild(backupItem);
        });
        
    } catch (error) {
        console.error('Error al cargar backups:', error);
        alert('Error al cargar la lista de backups');
    }
}

// Realizar backup
async function realizarBackup(tipo) {
    const token = localStorage.getItem('token');
    
    if (!confirm(`¿Estás seguro de realizar un backup ${tipo}?`)) {
        return;
    }
    
    try {
        const response = await fetch(`http://172.20.10.2:5000/api/backup/${tipo}`, {
            method: 'POST',
            headers: { 'Authorization': 'Bearer ' + token }
        });
        
        if (!response.ok) throw new Error('Error al realizar backup');
        
        const result = await response.json();
        alert(`✅ ${result.mensaje}\nArchivo: ${result.archivo}`);
        
        // Recargar lista de backups
        cargarBackups();
        cargarBitacora();
        
    } catch (error) {
        console.error('Error al realizar backup:', error);
        alert('Error al realizar backup: ' + error.message);
    }
}

// Restaurar backup
async function restaurarBackup() {
    const token = localStorage.getItem('token');
    const select = document.getElementById('selectBackup');
    const archivo = select.value;
    
    if (!archivo) {
        alert('Por favor selecciona un archivo de backup');
        return;
    }
    
    if (!confirm(`⚠️ ¿ESTÁS ABSOLUTAMENTE SEGURO?\n\nEsta acción RESTAURARÁ la base de datos con el backup seleccionado.\n\nTODOS los datos posteriores al backup se PERDERÁN.\n\n¿Continuar?`)) {
        return;
    }
    
    try {
        const response = await fetch('http://172.20.10.2:5000/api/backup/restaurar', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ' + token
            },
            body: JSON.stringify({ archivo })
        });
        
        if (!response.ok) throw new Error('Error al restaurar backup');
        
        const result = await response.json();
        alert('✅ ' + result.mensaje);
        
        // Recargar bitácora
        cargarBitacora();
        
    } catch (error) {
        console.error('Error al restaurar backup:', error);
        alert('Error al restaurar backup: ' + error.message);
    }
}

// Cargar bitácora del sistema
// Cargar bitácora del sistema (versión corregida)
async function cargarBitacora() {
    const token = localStorage.getItem('token');
    
    try {
        const response = await fetch('http://172.20.10.2:5000/api/backup/bitacora?limite=20', {
            headers: { 'Authorization': 'Bearer ' + token }
        });
        
        if (!response.ok) throw new Error('Error al cargar bitácora');
        
        const data = await response.json();
        const container = document.getElementById('tablaBitacora');
        
        if (data.datos.length === 0) {
            container.innerHTML = '<p style="color: #999; text-align: center; padding: 20px;">No hay registros en la bitácora</p>';
            return;
        }
        
        // Encabezados con tema claro
        let html = `
            <div style="background: #f8f9fa; border-radius: 5px; overflow: hidden; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">
            <table style="width: 100%; border-collapse: collapse;">
                <thead>
                    <tr style="background: #e9ecef;">
                        <th style="padding: 12px; text-align: left; color: #495057; border-bottom: 2px solid #dee2e6; font-weight: bold;">Fecha/Hora</th>
                        <th style="padding: 12px; text-align: left; color: #495057; border-bottom: 2px solid #dee2e6; font-weight: bold;">Operación</th>
                        <th style="padding: 12px; text-align: left; color: #495057; border-bottom: 2px solid #dee2e6; font-weight: bold;">Tabla</th>
                        <th style="padding: 12px; text-align: left; color: #495057; border-bottom: 2px solid #dee2e6; font-weight: bold;">Descripción</th>
                    </tr>
                </thead>
                <tbody>
        `;
        
        data.datos.forEach(registro => {
            html += `
                <tr style="border-bottom: 1px solid #dee2e6; background: white;">
                    <td style="padding: 12px; color: #212529;">${new Date(registro.fecha_hora).toLocaleString()}</td>
                    <td style="padding: 12px;">
                        <span style="padding: 4px 8px; border-radius: 3px; font-size: 0.8em; color: white;
                            background: ${getColorOperacion(registro.tipo_operacion)};">
                            ${registro.tipo_operacion}
                        </span>
                    </td>
                    <td style="padding: 12px; color: #212529;">${registro.tabla_afectada || 'N/A'}</td>
                    <td style="padding: 12px; color: #212529;">${registro.descripcion || 'Sin descripción'}</td>
                </tr>
            `;
        });
        
        html += `
                </tbody>
            </table>
            </div>
            <div style="margin-top: 10px; color: #6c757d; text-align: center;">
                Mostrando ${data.datos.length} de ${data.total} registros
            </div>
        `;
        
        container.innerHTML = html;
        
    } catch (error) {
        console.error('Error al cargar bitácora:', error);
        container.innerHTML = '<p style="color: #dc3545; text-align: center;">Error al cargar la bitácora</p>';
    }
}
// Funciones auxiliares
function formatearTamaño(bytes) {
    if (bytes < 1024) return bytes + ' B';
    if (bytes < 1048576) return (bytes / 1024).toFixed(1) + ' KB';
    return (bytes / 1048576).toFixed(1) + ' MB';
}

function getColorOperacion(operacion) {
    const colores = {
        'INSERT': '#27ae60',
        'UPDATE': '#3498db',
        'DELETE': '#e74c3c',
        'BACKUP': '#9b59b6',
        'BEGIN': '#f39c12',
        'COMMIT': '#2ecc71',
        'ROLLBACK': '#e67e22'
    };
    return colores[operacion] || '#7f8c8d';
}

// Función para descargar backup 
async function descargarBackup(nombreArchivo) {
    const token = localStorage.getItem('token');
    
    try {
        // Crear enlace de descarga
        const downloadLink = document.createElement('a');
        downloadLink.href = `http://172.20.10.2:5000/api/backup/descargar/${encodeURIComponent(nombreArchivo)}`;
        downloadLink.setAttribute('Authorization', `Bearer ${token}`);
        downloadLink.setAttribute('download', nombreArchivo);
        downloadLink.style.display = 'none';
        
        document.body.appendChild(downloadLink);
        downloadLink.click();
        document.body.removeChild(downloadLink);
        
    } catch (error) {
        console.error('Error al descargar backup:', error);
        alert('Error al descargar el archivo');
    }
}

// Y también mejora el item de backup para mostrar mejor la información:
backupItem.innerHTML = `
    <div style="flex: 1;">
        <strong style="color: white;">${backup.nombre}</strong>
        <div style="color: #ddd; font-size: 0.9em; margin-top: 5px;">
            📦 ${formatearTamaño(backup.tamaño)} • 
            📅 ${new Date(backup.fecha).toLocaleDateString()} • 
            🕒 ${new Date(backup.fecha).toLocaleTimeString()}
        </div>
    </div>
    <div style="display: flex; gap: 10px;">
        <button onclick="descargarBackup('${backup.nombre}')" 
                style="background-color: #3498db; color: white; padding: 8px 12px; border: none; border-radius: 3px; cursor: pointer;">
            ⬇️ Descargar
        </button>
        <button onclick="verInfoBackup('${backup.nombre}')" 
                style="background-color: #7f8c8d; color: white; padding: 8px 12px; border: none; border-radius: 3px; cursor: pointer;">
            🔍 Info
        </button>
    </div>
`;

// Puedes agregar esta función para ver información del backup
function verInfoBackup(nombreArchivo) {
    alert(`Información del backup:\n\nArchivo: ${nombreArchivo}\n\nPara restaurar este backup, selecciónalo en el menú "Restaurar Backup" y haz clic en "Restaurar".`);
}

