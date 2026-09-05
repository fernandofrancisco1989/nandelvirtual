import fs from 'node:fs';
import path from 'node:path';
const ROOT = process.env.OSA_ROOT;
const OUT = path.join(ROOT, 'BOSSY_DELTA_CURADO.json');
const curado = build();
fs.writeFileSync(OUT, JSON.stringify(curado, null, 2));
