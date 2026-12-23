// Study progress, kept only in this browser.
const KEY = 'learnml';
export interface Progress { v: 1; read: Record<string, string>; answers: Record<string, { ok: boolean; on: string }> }

const empty = (): Progress => ({ v: 1, read: {}, answers: {} });
const isMap = (x: unknown) => typeof x === 'object' && x !== null && !Array.isArray(x);
const today = () => new Date().toLocaleDateString('en-CA'); // YYYY-MM-DD, local time

export function parseProgress(text: string): Progress | null {
  try {
    const p = JSON.parse(text);
    return p?.v === 1 && isMap(p.read) && isMap(p.answers) ? p : null;
  } catch { return null; }
}

export function load(): Progress {
  try { return parseProgress(localStorage.getItem(KEY) ?? '') ?? empty(); } catch { return empty(); }
}

export function save(p: Progress): boolean {
  try {
    localStorage.setItem(KEY, JSON.stringify(p));
    // Asks the browser not to evict this. Safari usually agrees only for Home Screen apps.
    navigator.storage?.persist?.().catch(() => {});
    return true;
  } catch { return false; }
}

export function recordAnswer(id: string, ok: boolean) {
  const p = load();
  p.answers[id] = { ok, on: today() };
  save(p);
}

export function setRead(lesson: string, read: boolean) {
  const p = load();
  if (read) p.read[lesson] = today(); else delete p.read[lesson];
  save(p);
}
