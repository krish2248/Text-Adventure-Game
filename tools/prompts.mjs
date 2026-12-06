// Writes assets/image-prompts.csv and assets/audio-prompts.csv from the stories themselves,
// so every location the game uses has exactly one prompt row. One shared style line per story
// keeps each set visually consistent.
import { writeFileSync } from 'node:fs';
import path from 'node:path';
import { ROOT, storyIds, readSource, analyse } from './stories-lib.mjs';

const STYLE = {
  ashgrove: 'found-footage horror still, 1998 camcorder look, muted desaturated colours, deep shadows, single light source, no text, no people in foreground',
  'black-ledger': 'film noir cinematography, 1987 Vienna, black and white, hard light through rain, wet cobblestones, long shadows, no text',
  'long-way-out': 'painterly wilderness concept art, Yukon in October, cold blue and burnt orange palette, vast scale, snow, black spruce, no text',
  'ember-crown': 'painted fantasy concept art, muted earth tones, warm candlelight and ember glow, volumetric light, illuminated-manuscript mood, no text, no people in foreground',
  meridian: 'hard science fiction concept art, 2160s research station, utilitarian, green-tinted monitors, gas giant light through viewports, no text',
  'last-ferry': 'cinematic thriller still, coastal Scottish town at night, orange firelight against blue dawn, rain-slick streets, anamorphic, no text',
};
const NEG = 'text, watermark, logo, signature, gore, extra fingers, cartoon, low resolution';
const q = (s) => `"${String(s).replace(/"/g, '""')}"`;
const rows = [['story', 'location_id', 'filename', 'prompt', 'negative_prompt', 'aspect'].join(',')];
const audio = [['story', 'id', 'type', 'description', 'currently'].join(',')];
for (const id of storyIds()) {
  const meta = analyse(id, readSource(id));
  for (const loc of meta.scenes) {
    const place = loc.replace(/_/g, ' ');
    rows.push([id, loc, `${loc}.png`, q(`${place}, ${STYLE[id] ?? 'cinematic concept art, no text'}`), q(NEG), '16:9'].join(','));
  }
  const src = readSource(id);
  for (const m of new Set([...src.matchAll(/#\s*music:\s*(\w+)/g)].map((x) => x[1]))) audio.push([id, m, 'ambient loop', q(`${m} ambience bed, 60-90 s seamless loop`), 'procedural WebAudio'].join(','));
  for (const m of new Set([...src.matchAll(/#\s*sfx:\s*(\w+)/g)].map((x) => x[1]))) audio.push([id, m, 'one-shot', q(`${m} sound effect`), 'procedural WebAudio'].join(','));
}
writeFileSync(path.join(ROOT, 'assets', 'image-prompts.csv'), rows.join('\n') + '\n');
writeFileSync(path.join(ROOT, 'assets', 'audio-prompts.csv'), audio.join('\n') + '\n');
console.log(`${rows.length - 1} image prompts, ${audio.length - 1} audio rows`);
