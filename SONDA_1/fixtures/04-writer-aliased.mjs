import { writeFile as wf, readFile as rf } from 'node:fs/promises';
const OUT = './BOSSY_DELTA_CURADO.json';
await wf(OUT, JSON.stringify(x));
