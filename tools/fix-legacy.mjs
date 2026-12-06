// One-off repair of the original 8 stories (Dec 2026): 5 broken links, 15 unreachable scenes.
import { writeFileSync, readFileSync } from 'node:fs';
const { default: a } = await import('../stories/legacy/legacy-data.mjs');

const add = (story, text) => a[story].push({ text, options: [] }) - 1;
// Broken links -> write the missing scenes they point to.
a['Dungeon Crawl'][38].options[1].next = add('Dungeon Crawl', 'You wish for freedom. The voice is quiet for a long time, then the stone around you thins like morning fog. You walk out of the mountain with nothing but your life — and it is enough.');
a['Prison Escape'][36].options[1].next = add('Prison Escape', 'You leave at once, cutting through the pines in the dark. By sunrise you reach the highway, and a trucker who asks no questions. Freedom — for now.');
a['Prison Escape'][39].options[0].next = add('Prison Escape', "The ranger's safe house is real: a cellar, a bunk, a new name in an envelope. For the first time in years you sleep without listening for footsteps.");
a['CIA Mission'][23].options[1].next = add('CIA Mission', 'You bury it. The cover-up holds, your career thrives, and on quiet nights you wonder what the truth would have cost.');
a['Ancient Curse'][36].options[1].next = add('Ancient Curse', 'You draw steel. Your blade passes through the spirits like mist; theirs do not pass through you. The throne room gains one more guardian.');

// Medieval Fantasy: scenes 25–39 had off-by-one targets and nothing led to them.
const m = a['Medieval Fantasy'];
for (const i of [25, 28, 31, 34, 37]) m[i].options.forEach((o, k) => (o.next = i + 1 + k));
m[2].options.push({ text: 'Ask Maldrin why he knows so much about dragons', next: 31 });
m[3].options.push({ text: "Listen to the sword's whisper", next: 34 });
m[10].options.push({ text: 'Step through the shimmering rift instead', next: 25 });
m[12].options.push({ text: 'Follow the will-o’-wisps deeper into the wood', next: 28 });
m[14].options.push({ text: 'Ask the child who has been following you who she is', next: 37 });

const body = 'export default ' + JSON.stringify(a, null, 2) + ';\n';
writeFileSync(new URL('../stories/legacy/legacy-data.mjs', import.meta.url), body);
if (process.argv.includes('--patch-html')) {
  const p = new URL('../index.html', import.meta.url);
  const html = readFileSync(p, 'utf8');
  const start = html.indexOf('const adventures = {');
  const end = html.indexOf('\n    };', start) + '\n    };'.length;
  writeFileSync(p, html.slice(0, start) + 'const adventures = ' + JSON.stringify(a, null, 2) + ';' + html.slice(end));
}
console.log('legacy stories repaired');
