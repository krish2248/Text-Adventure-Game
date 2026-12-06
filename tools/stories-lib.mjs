// Shared helpers for building and checking stories.
// A story lives in stories/<id>/ as one or more .ink files, concatenated in filename order.
// Story-level metadata comes from global tags at the very top of the first file:
//   # title: …   # genre: …   # skin: footage|noir|crt|parchment|survival|cinema
//   # blurb: …   # palette: #hex,#hex,#hex   # hud: var:Label:max, …   # items: var:Label, …
// Line tags inside the story:
//   # scene: location_id    # mood: danger|calm|rain|fog|embers|dark|snow|storm|dust
//   # music: bed_id   # sfx: sound_id   # chapter: N ; Title
//   # ending: id ; Title ; good|bad|secret|neutral   # achievement: id ; Title ; how it was earned
// (Ink doesn't allow '|' inside tags, so fields are separated with ';'.)
import { readFileSync, readdirSync, statSync, existsSync } from 'node:fs';
import path from 'node:path';
import { createRequire } from 'node:module';
const require = createRequire(import.meta.url);
const { Compiler } = require('inkjs/compiler/Compiler');
const { CompilerOptions } = require('inkjs/compiler/CompilerOptions');

export const ROOT = path.resolve(import.meta.dirname, '..');
export const STORIES = path.join(ROOT, 'stories');

export function storyIds() {
  return readdirSync(STORIES)
    .filter((d) => d !== 'legacy' && statSync(path.join(STORIES, d)).isDirectory() && readdirSync(path.join(STORIES, d)).some((f) => f.endsWith('.ink')))
    .sort();
}

export function legacyIds() {
  const dir = path.join(STORIES, 'legacy');
  if (!existsSync(dir)) return [];
  return readdirSync(dir).filter((f) => f.endsWith('.ink')).map((f) => f.replace(/\.ink$/, '')).sort();
}

export function readSource(id, legacy = false) {
  if (legacy) return readFileSync(path.join(STORIES, 'legacy', `${id}.ink`), 'utf8');
  const dir = path.join(STORIES, id);
  return readdirSync(dir)
    .filter((f) => f.endsWith('.ink'))
    .sort()
    .map((f) => readFileSync(path.join(dir, f), 'utf8'))
    .join('\n\n');
}

export function compile(source) {
  const c = new Compiler(source, new CompilerOptions(null, [], true));
  let story = null;
  try {
    story = c.Compile();
  } catch (e) {
    if (!c.errors.length) c.errors.push(String(e));
  }
  return { story, errors: c.errors, warnings: c.warnings };
}

const parseList = (v) => (v ? v.split(',').map((s) => s.trim()).filter(Boolean) : []);

/** Global metadata + everything extractable statically from the source. */
export function analyse(id, source, legacy = false) {
  const meta = { id, legacy, title: id, genre: '', skin: 'cinema', blurb: '', palette: [], hud: [], items: [] };
  for (const line of source.split('\n')) {
    const t = line.trim();
    if (t.startsWith('===')) break;
    const m = t.match(/^#\s*(\w+)\s*:\s*(.+)$/);
    if (!m) continue;
    const [, k, v] = m;
    if (k === 'hud') meta.hud = parseList(v).map((s) => { const [varName, label, max] = s.split(':'); return { var: varName, label, max: Number(max) || 10 }; });
    else if (k === 'items') meta.items = parseList(v).map((s) => { const [varName, label] = s.split(':'); return { var: varName, label }; });
    else if (k === 'palette') meta.palette = parseList(v);
    else meta[k] = v.trim();
  }
  const endings = new Map();
  const achievements = new Map();
  const chapters = [];
  const scenes = new Set();
  for (const m of source.matchAll(/#\s*ending:\s*([^;#\n]+);([^;#\n]+);?\s*([a-z]+)?/g)) endings.set(m[1].trim(), { id: m[1].trim(), title: m[2].trim(), kind: (m[3] ?? 'neutral').trim() });
  for (const m of source.matchAll(/#\s*achievement:\s*([^;#\n]+);([^;#\n]+);?([^#\n]*)/g)) achievements.set(m[1].trim(), { id: m[1].trim(), title: m[2].trim(), desc: m[3].trim() });
  for (const m of source.matchAll(/#\s*chapter:\s*(\d+)\s*;\s*([^#\n]+)/g)) chapters.push({ n: Number(m[1]), title: m[2].trim() });
  for (const m of source.matchAll(/#\s*scene:\s*([\w-]+)/g)) scenes.add(m[1]);

  // Knot graph for the path map: knot -> knots it diverts to.
  const graph = {};
  let current = null;
  for (const line of source.split('\n')) {
    const k = line.match(/^\s*===\s*(\w+)/);
    if (k && k[1] === 'function') {
      current = null;
      continue;
    }
    if (k) {
      current = k[1];
      graph[current] ??= [];
      continue;
    }
    if (!current) continue;
    for (const d of line.matchAll(/->\s*(\w+)/g)) {
      const target = d[1];
      if (target !== 'END' && target !== 'DONE' && target !== current && !graph[current].includes(target)) graph[current].push(target);
    }
  }
  // Prose word count: lines that aren't logic, tags, choices markup or comments.
  let words = 0;
  for (const raw of source.split('\n')) {
    let l = raw.replace(/\/\/.*$/, '').replace(/#.*$/, '').trim();
    if (!l || l.startsWith('===') || l.startsWith('=') || l.startsWith('~') || l.startsWith('VAR') || l.startsWith('CONST') || l.startsWith('->') || l.startsWith('INCLUDE')) continue;
    l = l.replace(/^[*+\-\s]+/, '').replace(/\{[^}]*\}/g, ' ').replace(/->\s*\w+/g, '').replace(/[[\]]/g, '');
    words += l.split(/\s+/).filter((w) => /[a-zA-Z]/.test(w)).length;
  }
  for (const k of Object.keys(graph)) for (const t of graph[k]) if (!(t in graph)) graph[k] = graph[k].filter((x) => x in graph);
  return {
    ...meta,
    endings: [...endings.values()],
    achievements: [...achievements.values()],
    chapters: chapters.sort((a, b) => a.n - b.n),
    scenes: [...scenes],
    graph,
    words,
  };
}

/** Seeded RNG so playthrough checks are reproducible. */
export function rng(seed) {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

/**
 * Plays the story `runs` times with random choices. Returns per-run outcomes and coverage.
 * A run "dead-ends" if the story stops without an `ending:` tag.
 */
export function simulate(story, runs = 1000, seed = 1, knots = []) {
  const json = story.ToJson();
  const random = rng(seed);
  const result = { endingsHit: new Map(), deadEnds: [], errors: [], knots: new Set(), maxSteps: 0, wordsPerRun: [], choicesPerRun: [] };
  for (let r = 0; r < runs; r++) {
    const s = new story.constructor(json);
    s.onError = (msg) => result.errors.push(msg);
    let ending = null;
    let steps = 0;
    let words = 0;
    let lastText = '';
    try {
      while (steps < 2000) {
        while (s.canContinue) {
          const text = s.Continue();
          lastText = text;
          words += text.split(/\s+/).filter(Boolean).length;
          for (const t of s.currentTags) {
            const m = t.match(/^ending:\s*([^;]+)/);
            if (m) ending = m[1].trim();
          }
        }
        if (!s.currentChoices.length) break;
        const pick = Math.floor(random() * s.currentChoices.length);
        s.ChooseChoiceIndex(pick);
        steps++;
      }
    } catch (e) {
      result.errors.push(String(e.message ?? e));
    }
    for (const k of knots) if (!result.knots.has(k) && s.state.VisitCountAtPathString(k) > 0) result.knots.add(k);
    result.maxSteps = Math.max(result.maxSteps, steps);
    result.wordsPerRun.push(words);
    result.choicesPerRun.push(steps);
    if (steps >= 2000) result.errors.push('run exceeded 2000 choices (loop?)');
    if (ending) result.endingsHit.set(ending, (result.endingsHit.get(ending) ?? 0) + 1);
    else if (result.deadEnds.length < 5) result.deadEnds.push(lastText.trim().slice(0, 100) || '(no text)');
    else result.deadEnds.push('…');
  }
  return result;
}
