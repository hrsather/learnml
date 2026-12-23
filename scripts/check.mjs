// Content rules that a build alone won't catch.
import { readFileSync, readdirSync } from 'node:fs';
import { parse } from 'yaml';

const read = (p) => readFileSync(new URL(`../src/${p}`, import.meta.url), 'utf8');
const errors = [];
const fail = (where, msg) => errors.push(`${where}: ${msg}`);

const exam = parse(read('data/ncp-aai.yaml'));
const concepts = parse(read('data/concepts.yaml'));
const sources = new Set(parse(read('data/sources.yaml')).map((s) => s.id));
const objectives = new Set(exam.domains.flatMap((d) => Object.keys(d.objectives)));

const total = exam.domains.reduce((n, d) => n + d.weight, 0);
if (total !== 100) fail('ncp-aai.yaml', `weights add up to ${total}`);
for (const c of concepts) for (const o of c.objectives) if (!objectives.has(o)) fail(c.id, `unknown objective ${o}`);
const covered = new Set(concepts.filter((c) => !c.foundation).flatMap((c) => c.objectives));
for (const o of objectives) if (!covered.has(o)) fail('concepts.yaml', `no lesson covers ${o}`);

const seen = new Set();
const lessons = readdirSync(new URL('../src/content/docs/lessons', import.meta.url)).filter((f) => f.endsWith('.mdx'));
for (const file of lessons) {
  const id = file.replace('.mdx', '');
  const text = read(`content/docs/lessons/${file}`);
  const meta = parse(text.split(/^---$/m)[1]);
  if (!concepts.some((c) => c.id === id)) fail(id, 'not in concepts.yaml');
  for (const key of ['summary', 'minutes', 'objectives', 'sources']) if (!meta[key]) fail(id, `missing ${key}`);
  for (const s of meta.sources ?? []) if (!sources.has(s)) fail(id, `unknown source ${s}`);
  for (const o of meta.objectives ?? []) if (!objectives.has(o)) fail(id, `unknown objective ${o}`);

  for (const q of parse(read(`quizzes/${id}.yaml`))) {
    if (seen.has(q.id)) fail(q.id, 'duplicate id');
    seen.add(q.id);
    if (q.options.filter((o) => o.correct).length !== 1) fail(q.id, 'needs exactly one correct option');
    if (q.options.some((o) => !o.why)) fail(q.id, 'every option needs a why');
    if (!sources.has(q.source)) fail(q.id, `unknown source ${q.source}`);
    if (!text.includes(`part="${q.part}"`)) fail(q.id, `part ${q.part} is not used on the page`);
  }
}

if (errors.length) { console.error(errors.join('\n')); process.exit(1); }
console.log(`${lessons.length} lesson(s), ${seen.size} questions, ${objectives.size} objectives: ok`);
