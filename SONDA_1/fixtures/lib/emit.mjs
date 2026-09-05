import fs from 'node:fs';
export function emitCurado(d) {
  fs.writeFileSync('./BOSSY_DELTA_CURADO.json', JSON.stringify(d));
}
