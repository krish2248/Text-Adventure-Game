// Image pipeline: drop PNG/JPGs into assets/raw/<story>/<location_id>.png
// -> public/img/<story>/<location_id>-{1080,1920}.{avif,webp} (each < 300 KB) + public/img/manifest.json.
// The game uses a real image for a location when the manifest has it, otherwise procedural art.
import sharp from 'sharp';
import { readdirSync, mkdirSync, writeFileSync, statSync, existsSync } from 'node:fs';
import path from 'node:path';

const ROOT = path.resolve(import.meta.dirname, '..');
const RAW = path.join(ROOT, 'assets', 'raw');
const OUT = path.join(ROOT, 'public', 'img');
const manifest = {};
if (!existsSync(RAW)) mkdirSync(RAW, { recursive: true });
for (const story of readdirSync(RAW).filter((d) => statSync(path.join(RAW, d)).isDirectory())) {
  mkdirSync(path.join(OUT, story), { recursive: true });
  manifest[story] = {};
  for (const file of readdirSync(path.join(RAW, story)).filter((f) => /\.(png|jpe?g|webp)$/i.test(f))) {
    const id = file.replace(/\.\w+$/, '');
    for (const width of [1080, 1920]) {
      for (const fmt of ['avif', 'webp']) {
        let quality = fmt === 'avif' ? 55 : 78;
        let buf;
        do {
          buf = await sharp(path.join(RAW, story, file)).resize({ width, withoutEnlargement: true })[fmt]({ quality }).toBuffer();
          quality -= 6;
        } while (buf.length > 300_000 && quality > 20);
        writeFileSync(path.join(OUT, story, `${id}-${width}.${fmt}`), buf);
      }
    }
    manifest[story][id] = id;
    console.log(`✓ ${story}/${id}`);
  }
}
writeFileSync(path.join(OUT, 'manifest.json'), JSON.stringify(manifest, null, 2));
console.log('manifest written');
