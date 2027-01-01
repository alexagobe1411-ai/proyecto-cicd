// TEXTO QUE SE CAMBIA EN LA DEMO
const MENSAJE = 'PIPELINE,desde DESA A Produccion';

// Devuelve el saludo con el nombre del entorno
function crearSaludo(entorno) {
  if (!entorno) {
    return `${MENSAJE} (entorno desconocido)`;
  }
  return `${MENSAJE} en ${entorno}`;
}

module.exports = { crearSaludo };
