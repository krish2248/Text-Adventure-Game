// Checks the legacy scene-array stories: broken links, unreachable scenes, scene/word counts.
const { default: a } = await import('../stories/legacy/legacy-data.mjs');
let bad = 0;
for (const [name, sc] of Object.entries(a)) {
  const broken = [];
  sc.forEach((s, i) => s.options.forEach((o) => !(o.next in sc) && broken.push(`${i}->${o.next}`)));
  const seen = new Set([0]);
  const q = [0];
  while (q.length) for (const o of sc[q.pop()]?.options ?? []) if (sc[o.next] && !seen.has(o.next)) seen.add(o.next), q.push(o.next);
  const unreachable = sc.length - seen.size;
  const words = sc.reduce((n, s) => n + s.text.split(/\s+/).length, 0);
  bad += broken.length + unreachable;
  console.log(`${name.padEnd(20)} scenes ${String(sc.length).padStart(3)}  words ${String(words).padStart(4)}  broken ${broken.length}  unreachable ${unreachable}`);
}
if (bad) process.exit(1);
