import { parse } from 'yaml';
import examRaw from './data/ncp-aai.yaml?raw';
import conceptsRaw from './data/concepts.yaml?raw';
import sourcesRaw from './data/sources.yaml?raw';

export interface Option { text: string; correct?: boolean; why: string }
export interface Question { id: string; part: string; prompt: string; options: Option[]; source: string; lesson: string }
export interface Source { id: string; title: string; by: string; url: string; checked: string; note?: string }
export interface Concept { id: string; title: string; objectives: string[]; covers: string; foundation?: boolean; legacy?: boolean }
export interface Domain { id: number; name: string; weight: number; objectives: Record<string, string> }

export const exam = parse(examRaw) as { exam: string; domains: Domain[] };
export const concepts = parse(conceptsRaw) as Concept[];
export const sources = parse(sourcesRaw) as Source[];
export const sourceById = new Map(sources.map((s) => [s.id, s]));

const files = import.meta.glob<string>('./quizzes/*.yaml', { query: '?raw', import: 'default', eager: true });
export const questions: Question[] = Object.entries(files).flatMap(([path, raw]) => {
  const lesson = path.split('/').pop()!.replace('.yaml', '');
  return (parse(raw) as Question[]).map((q) => ({ ...q, lesson }));
});

const base = import.meta.env.BASE_URL.replace(/\/$/, '');
export const link = (path: string) => `${base}${path}`;
