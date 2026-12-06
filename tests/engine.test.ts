import { describe, it, expect } from 'vitest';
import { createRequire } from 'node:module';
import { StoryRunner, type StoryMeta } from '../src/engine';
import { archetypeOf, paint } from '../src/art';
import { layout } from '../src/pathmap';

const require = createRequire(import.meta.url);
const { Compiler } = require('inkjs/compiler/Compiler');
const { CompilerOptions } = require('inkjs/compiler/CompilerOptions');

const SRC = `
VAR hp = 3
VAR torch = false
-> start
=== start ===
# chapter: 1 ; Opening
# scene: cave_entrance
# mood: dark
You stand at the mouth of a cave.
* [Take the torch] -> torch_room
* [Walk in blind] -> dark
=== torch_room ===
~ torch = true
You take the torch. # sfx: click
-> dark
=== dark ===
# scene: cave_lake
~ hp -= 1
{torch: The lake glitters.|You hear water.} # achievement: lake ; The Lake ; found it
+ [Swim] -> swim
=== swim ===
You swim. # ending: swam ; Into the Deep ; secret
-> END
`;
const meta = (graph: Record<string, string[]>): StoryMeta => ({ id: 't', legacy: false, title: 'T', genre: '', skin: 'cinema', blurb: '', palette: [], hud: [], items: [], endings: [], achievements: [], chapters: [], scenes: [], graph, words: 0, minutes: 1, images: {} });

function runner() {
  const json = new Compiler(SRC, new CompilerOptions(null, [], true)).Compile().ToJson();
  return new StoryRunner(json, meta({ start: ['torch_room', 'dark'], torch_room: ['dark'], dark: ['swim'], swim: [] }));
}

describe('StoryRunner', () => {
  it('packages text, choices and presentation tags into a beat', () => {
    const r = runner();
    const b = r.next();
    expect(b.page.paragraphs).toEqual(['You stand at the mouth of a cave.']);
    expect(b.page.scene).toBe('cave_entrance');
    expect(b.page.mood).toBe('dark');
    expect(b.chapter).toEqual({ n: 1, title: 'Opening' });
    expect(b.choices.map((c) => c.text)).toEqual(['Take the torch', 'Walk in blind']);
  });

  it('tracks variables, sfx, achievements, endings and the route', () => {
    const r = runner();
    let b = r.next();
    r.choose(0, b.page);
    b = r.next();
    expect(b.sfx).toEqual(['click']);
    expect(b.page.paragraphs.join(' ')).toContain('The lake glitters.');
    expect(b.achievements[0]).toMatchObject({ id: 'lake', title: 'The Lake' });
    expect(r.variable('torch')).toBe(true);
    expect(r.variable('hp')).toBe(2);
    r.choose(0, b.page);
    b = r.next();
    expect(b.ending).toEqual({ id: 'swam', title: 'Into the Deep', kind: 'secret' });
    expect(r.route).toEqual(['start', 'torch_room', 'dark', 'swim']);
  });

  it('undo restores state, variables and page', () => {
    const r = runner();
    const first = r.next();
    r.choose(1, first.page);
    r.next();
    expect(r.variable('hp')).toBe(2);
    const page = r.back();
    expect(page?.paragraphs).toEqual(first.page.paragraphs);
    expect(r.variable('hp')).toBe(3);
    expect(r.currentChoices).toHaveLength(2);
    expect(r.canUndo).toBe(false);
  });

  it('save/load round-trips through JSON', () => {
    const r = runner();
    const b = r.next();
    r.choose(0, b.page);
    const b2 = r.next();
    const saved = r.saveState();
    const r2 = runner();
    r2.load(saved, b2.page, r.route);
    expect(r2.variable('torch')).toBe(true);
    expect(r2.currentChoices.map((c) => c.text)).toEqual(['Swim']);
  });
});

describe('art + map', () => {
  it('infers archetypes from location ids', () => {
    expect(archetypeOf('hollis_cellar')).toBe('cave');
    expect(archetypeOf('station_corridor_b')).toBe('corridor');
    expect(archetypeOf('dark_forest_edge')).toBe('forest');
  });
  it('paints deterministic SVG per location', () => {
    expect(paint('x_room', { skin: 'cinema' })).toBe(paint('x_room', { skin: 'cinema' }));
    expect(paint('x_room', { skin: 'cinema' })).toMatch(/^<svg/);
  });
  it('lays out every knot, unreachable ones in trailing columns', () => {
    const { pos } = layout({ a: ['b'], b: [], c: [] }, 'a');
    expect([...pos.keys()].sort()).toEqual(['a', 'b', 'c']);
    expect(pos.get('a')!.x).toBe(0);
    expect(pos.get('b')!.x).toBe(1);
  });
});
