// Converts the original scene-array stories into Ink (one knot per scene) under stories/legacy/.
import { writeFileSync, mkdirSync } from 'node:fs';
const { default: a } = await import('../stories/legacy/legacy-data.mjs');
const style = {
  'Medieval Fantasy': ['parchment', 'Fantasy', 'castle'],
  'Dungeon Crawl': ['parchment', 'Fantasy', 'dungeon'],
  'Prison Escape': ['noir', 'Thriller', 'prison'],
  'Horror Mansion': ['footage', 'Horror', 'mansion'],
  'CIA Mission': ['noir', 'Spy', 'city'],
  'Ancient Curse': ['parchment', 'Adventure', 'temple'],
  'Man Vs Wild': ['survival', 'Survival', 'forest'],
  'Zombie Apocalypse': ['footage', 'Horror', 'ruins'],
};
const esc = (t) => t.replace(/[{}#[\]\\|]/g, (c) => '\\' + c);
mkdirSync(new URL('../stories/legacy/', import.meta.url), { recursive: true });
for (const [name, scenes] of Object.entries(a)) {
  const id = name.toLowerCase().replace(/[^a-z]+/g, '-');
  const [skin, genre, loc] = style[name] ?? ['cinema', 'Adventure', 'forest'];
  const knot = (i) => `s${i}`;
  let ink = `# title: ${name}\n# genre: ${genre}\n# skin: ${skin}\n# blurb: A classic short from the original 2025 collection.\n\n-> ${knot(0)}\n\n`;
  scenes.forEach((s, i) => {
    ink += `=== ${knot(i)} ===\n# scene: ${loc}_${i % 6}\n${esc(s.text)}\n`;
    if (s.options.length === 0) {
      const title = s.text.split(/[.!?]/)[0].replace(/[|#;]/g, '').slice(0, 48).trim();
      ink += `# ending: e${i} ; ${title} ; neutral\n-> END\n\n`;
    } else {
      for (const o of s.options) ink += `+ [${esc(o.text)}] -> ${knot(o.next)}\n`;
      ink += '\n';
    }
  });
  writeFileSync(new URL(`../stories/legacy/${id}.ink`, import.meta.url), ink);
  console.log(`legacy/${id}.ink: ${scenes.length} scenes`);
}
