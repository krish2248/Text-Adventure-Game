// Compiles every story to public/stories/<id>.json and writes public/stories/index.json.
import { mkdirSync, writeFileSync, existsSync, readFileSync } from 'node:fs';
import path from 'node:path';
import { ROOT, storyIds, legacyIds, readSource, compile, analyse, simulate } from './stories-lib.mjs';

const out = path.join(ROOT, 'public', 'stories');
mkdirSync(out, { recursive: true });
const images = existsSync(path.join(ROOT, 'public', 'img', 'manifest.json')) ? JSON.parse(readFileSync(path.join(ROOT, 'public', 'img', 'manifest.json'), 'utf8')) : {};
const manifest = [];
for (const [id, legacy] of [...storyIds().map((i) => [i, false]), ...legacyIds().map((i) => [i, true])]) {
  const src = readSource(id, legacy);
  const meta = analyse(id, src, legacy);
  const { story, errors } = compile(src);
  if (!story) {
    console.error(`✗ ${id}:`, errors.join('\n'));
    process.exit(1);
  }
  const json = story.ToJson();
  writeFileSync(path.join(out, `${id}.json`), json);
  // Typical read length from simulated playthroughs (median), at ~200 words per minute.
  const sim = simulate(story, 400, 3, []);
  const sorted = [...sim.wordsPerRun].sort((a, b) => a - b);
  const median = sorted[Math.floor(sorted.length / 2)];
  manifest.push({ ...meta, minutes: Math.max(1, Math.round(median / 200)), images: images[id] ?? {} });
  console.log(`✓ ${legacy ? 'legacy/' : ''}${id}  (${meta.words} words, ~${Math.round(median / 200)} min per playthrough)`);
}
writeFileSync(path.join(out, 'index.json'), JSON.stringify(manifest));
