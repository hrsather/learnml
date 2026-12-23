// Reports source URLs that fail or now redirect somewhere else.
import { readFileSync } from 'node:fs';
import { parse } from 'yaml';

const sources = parse(readFileSync(new URL('../src/data/sources.yaml', import.meta.url), 'utf8'));
const results = await Promise.all(sources.map(async ({ id, url }) => {
  try {
    const r = await fetch(url, { signal: AbortSignal.timeout(30000), headers: { 'user-agent': 'Mozilla/5.0' } });
    if (!r.ok) return `FAIL  ${id}: HTTP ${r.status} ${url}`;
    if (r.url !== url) return `MOVED ${id}: ${url} -> ${r.url}`;
  } catch (e) { return `FAIL  ${id}: ${e.message} ${url}`; }
}));
const bad = results.filter(Boolean);
console.log(bad.join('\n') || `All ${sources.length} links ok`);
process.exitCode = bad.some((b) => b.startsWith('FAIL')) ? 1 : 0;
