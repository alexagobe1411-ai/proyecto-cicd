// Servidor web muy sencillo: muestra una página con el saludo, el entorno y la versión
const http = require('node:http');
const { crearSaludo } = require('./saludo');

// Estos valores los pone el pipeline al arrancar el contenedor
const ENTORNO = process.env.ENTORNO || 'LOCAL';
const VERSION = process.env.VERSION || '0';
const COLOR = ENTORNO === 'PRODUCCION' ? '#1b7f5b' : '#1f5fbf';

const servidor = http.createServer((peticion, respuesta) => {
  // /version la usan las pruebas del pipeline para saber qué versión hay desplegada
  if (peticion.url === '/version') {
    respuesta.writeHead(200, { 'Content-Type': 'text/plain; charset=utf-8' });
    respuesta.end(VERSION);
    return;
  }

  respuesta.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
  respuesta.end(`<!doctype html>
<html lang="es">
<head><meta charset="utf-8"><title>${ENTORNO}</title></head>
<body style="font-family:sans-serif;color:white;background:${COLOR};text-align:center;padding-top:20vh">
  <h1>${crearSaludo(ENTORNO)}</h1>
  <p>Versión ${VERSION}</p>
</body>
</html>`);
});

servidor.listen(3000, () => console.log(`${ENTORNO}: versión ${VERSION} en el puerto 3000`));
