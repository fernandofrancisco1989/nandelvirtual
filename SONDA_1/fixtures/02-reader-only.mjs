import fs from 'node:fs';
const CURADO = '/x/BOSSY_DELTA_CURADO.json';
const raw = fs.readFileSync(CURADO, 'utf8');
const delta = JSON.parse(raw);
fs.appendFileSync('/x/transport.log', 'lido\n');
