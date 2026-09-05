import fs from 'node:fs';
const CURADO = './BOSSY_DELTA_CURADO.json';
const d = fs.readFileSync(CURADO, 'utf8');
fs.writeFileSync('./noon-state.json', JSON.stringify({ok:true}));
