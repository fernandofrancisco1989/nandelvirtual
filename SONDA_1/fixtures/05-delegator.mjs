import { emitCurado } from './lib/emit.mjs';
import fs from 'node:fs';
const src = fs.readFileSync('./ledger.json', 'utf8');
emitCurado(JSON.parse(src));
