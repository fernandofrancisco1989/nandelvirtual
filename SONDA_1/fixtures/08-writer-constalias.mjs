import fs from 'node:fs';
const save = fs.writeFileSync;
const OUT = './BOSSY_DELTA_CURADO.json';
save(OUT, JSON.stringify(x));
