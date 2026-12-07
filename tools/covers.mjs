// Pre-renders each story's painted cover (src/art.ts) to a small WebP at build time.
// Rasterising the 1920×1080 vector covers in the browser cost ~1.5 s of main-thread time on phones.
import { createServer } from 'vite';
import { mkdirSync, readFileSync } from 'node:fs';
import sharp from 'sharp';

const server = await createServer({ logLevel: 'silent', server: { middlewareMode: true }, appType: 'custom' });
try {
  const { paint } = await server.ssrLoadModule('/src/art.ts');
  const idx = JSON.parse(readFileSync('public/stories/index.json', 'utf8'));
  const stories = idx.stories ?? idx;
  mkdirSync('public/covers', { recursive: true });
  for (const m of stories) {
    const svg = paint(m.scenes[0] ?? m.id, { palette: m.palette, skin: m.skin });
    await sharp(Buffer.from(svg)).resize(960, 540).webp({ quality: 72 }).toFile(`public/covers/${m.id}.webp`);
  }
  console.log(`covers: ${stories.length} written to public/covers/`);
} finally {
  await server.close();
}
