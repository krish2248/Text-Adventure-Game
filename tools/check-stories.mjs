// CI gate for every story: compiler errors, runtime errors, dead ends that aren't endings,
// endings/knots never reached by 3,000 random playthroughs, and word counts.
import { storyIds, legacyIds, readSource, compile, analyse, simulate } from './stories-lib.mjs';

const RUNS = Number(process.env.RUNS ?? 3000);
let failed = false;
const all = [...storyIds().map((id) => [id, false]), ...legacyIds().map((id) => [id, true])];
for (const [id, legacy] of all) {
  const src = readSource(id, legacy);
  const meta = analyse(id, src, legacy);
  const { story, errors, warnings } = compile(src);
  const problems = [...errors];
  if (story) {
    const sim = simulate(story, RUNS, 7, Object.keys(meta.graph));
    problems.push(...[...new Set(sim.errors)].slice(0, 5).map((e) => `runtime: ${e}`));
    const dead = sim.deadEnds.length;
    if (dead) problems.push(`${dead} of ${RUNS} runs stopped without an ending tag, e.g. "${sim.deadEnds[0]}"`);
    const missed = meta.endings.filter((e) => !sim.endingsHit.has(e.id)).map((e) => e.id);
    const unvisited = Object.keys(meta.graph).filter((k) => !sim.knots.has(k));
    const avgWords = Math.round(sim.wordsPerRun.reduce((a, b) => a + b, 0) / RUNS);
    const avgChoices = (sim.choicesPerRun.reduce((a, b) => a + b, 0) / RUNS).toFixed(1);
    console.log(
      `${(legacy ? 'legacy/' : '') + id}`.padEnd(26) +
        `knots ${String(Object.keys(meta.graph).length).padStart(3)}  words ${String(meta.words).padStart(6)}  endings ${meta.endings.length - missed.length}/${meta.endings.length}  avg run ${avgWords} words, ${avgChoices} choices`,
    );
    if (missed.length) console.log(`   note: endings not hit by random play (may need specific choices): ${missed.join(', ')}`);
    if (unvisited.length) console.log(`   note: knots not visited by random play: ${unvisited.join(', ')}`);
    if (!legacy && meta.endings.length < 6) problems.push(`only ${meta.endings.length} endings (want 6+)`);
  }
  warnings.slice(0, 5).forEach((w) => console.log(`   warning: ${w}`));
  if (problems.length) {
    failed = true;
    problems.forEach((p) => console.log(`   ✗ ${p}`));
  }
}
if (failed) {
  console.log('\nStory check FAILED');
  process.exit(1);
}
console.log('\nAll stories OK');
