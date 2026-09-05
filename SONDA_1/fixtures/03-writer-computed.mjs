import { writeFile } from 'node:fs/promises';
import path from 'node:path';
const prefix = 'BOSSY';
const dest = path.join(RUNTIME, `${prefix}_DELTA_CURADO.json`);
await writeFile(dest, payload);
