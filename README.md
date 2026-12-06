# Choicebound — cinematic interactive stories

![The House on Ashgrove Lane](docs/screenshot.png)

**Play:** https://krish2248.github.io/Text-Adventure-Game/

Long-form choose-your-path stories that play like films: every scene fills the screen, text types in over it, ambience crossfades, and choices come back to bite you chapters later.

## Stories
| Story | Genre / skin | Words | Endings |
|---|---|---:|---:|
| The House on Ashgrove Lane | Horror · found footage | 7,630 | 8 |
| Black Ledger | Spy noir · noir | 6,476 | 11 |
| The Ember Crown | Fantasy · parchment | 5,666 | 8 |
| The Long Way Out | Survival · survival HUD | 5,471 | 7 |
| Meridian | Sci-fi · CRT terminal | 4,280 | 7 |
| The Last Ferry | Outbreak thriller · cinema | 2,789 | 6 |

Plus the 8 original 2025 stories as **Classic shorts** (links repaired, converted to Ink). Counts are produced by `npm run check`.

## Features
- Stories written in [ink](https://www.inklestudios.com/ink/) and compiled at build time with inkjs: variables, inventory, conditional choices, delayed consequences.
- Tags drive presentation: `# scene:` (full-screen background), `# mood:` (rain, fog, embers, snow, storm, flashlight darkness, danger), `# music:` (ambience), `# sfx:`, `# chapter:`, `# ending:`, `# achievement:`.
- Procedural matte-painting backgrounds for every location (seeded SVG), with crossfade and Ken Burns drift; real images replace them automatically when added (see below).
- Typewriter text (skippable; slow/normal/fast/instant), staggered choices, HUD stats and inventory, low-health heartbeat.
- Six skins: found footage (REC, timecode, VHS noise), noir, CRT terminal, parchment, survival (compass, thermometer), cinema.
- Procedural WebAudio ambience and sound effects, with master/ambience/SFX volume.
- Autosave after every choice, 3 save slots, undo (off in hardcore mode), endings collection, achievements, chapter select after a completion, path map of your route (exportable PNG).
- Keyboard: 1–9 choose, Space skip, Z undo, F fullscreen, Esc library, M mute. Respects `prefers-reduced-motion`; phone portrait layout.
- Optional Supabase: "X% of players chose this" (shown only after choosing, only with 20+ answers) and a start → chapter → ending funnel. Schema in `supabase/schema.sql`.

## Run
```bash
npm install
npm run dev        # compiles stories, starts Vite
npm test           # legacy link check + 3,000 random playthroughs per story + unit tests
npm run build
```
`npm run check` fails on compiler errors, runtime errors, dead ends without an ending, or loops.

## Images and audio
`assets/image-prompts.csv` has one prompt per location (75), with one shared style line per story; `assets/audio-prompts.csv` lists every ambience/SFX id. Put images in `assets/raw/<story>/<location_id>.png` and run `npm run images` → AVIF + WebP at 1080/1920 px under 300 KB each, plus a manifest the game reads.

## Writing a story
Create `stories/<id>/01-*.ink`. Global tags at the top set `title`, `genre`, `skin`, `blurb`, `palette`, `hud` and `items`; see any existing story.

MIT licence. Story text © Krish Soni.
