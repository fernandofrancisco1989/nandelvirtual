import fs from 'node:fs';
const ws = fs.createWriteStream('./BOSSY_DELTA_CURADO.json');
ws.write(JSON.stringify(payload)); ws.end();
