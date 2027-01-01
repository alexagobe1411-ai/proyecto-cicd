// TEXTO QUE SE CAMBIA EN LA DEMO
const MENSAJE = 'Hola, esta es mi aplicación';

// Devuelve el saludo con el nombre del entorno
function crearSaludo(entorno) {
  if (!entorno) {
    return `${MENSAJE} (entorno desconocido)`;
  }
  return `${MENSAJE} en ${entorno}`;
}

module.exports = { crearSaludo };
