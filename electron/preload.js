// Puente seguro: hoy no expone nada al contenido web.
// Aquí irán, cuando existan, imprimir / guardar archivo / licencia.
const { contextBridge } = require('electron');
contextBridge.exposeInMainWorld('facturapro', { plataforma: 'windows-electron', version: '2.0.0' });
