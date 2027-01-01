// Reglas de calidad del código: si alguna no se cumple, el pipeline se para
const js = require('@eslint/js');
const globals = require('globals');

module.exports = [
  js.configs.recommended,
  {
    languageOptions: { sourceType: 'commonjs', globals: globals.node },
    rules: { eqeqeq: 'error', 'no-var': 'error' },
  },
];
