const test = require('node:test');
const assert = require('node:assert');
const { crearSaludo } = require('../src/saludo');

test('el saludo incluye el nombre del entorno', () => {
  assert.match(crearSaludo('DESARROLLO'), /DESARROLLO$/);
});

test('avisa si no se indica el entorno', () => {
  assert.match(crearSaludo(), /entorno desconocido/);
});
