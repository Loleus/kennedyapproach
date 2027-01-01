#!/usr/bin/env node
/* Stamp the build identity (the Locomotion pattern): hash every src/ and
   public/ file (except the stamp outputs themselves) into a 12-hex id,
   write it to src/game/build.ts (bundled BUILD_ID) and public/build.json
   (what the server reports). main.tsx force-reloads a stale tab when the
   two differ, so an old bundle can never keep running after an update.
   Run automatically before every build (`prebuild`, build.mjs). */
import fs from 'node:fs/promises'
import fss from 'node:fs'
import path from 'node:path'
import crypto from 'node:crypto'
import { fileURLToPath } from 'node:url'

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')
const BUILD_TS = path.join(ROOT, 'src', 'game', 'build.ts')
const JSON_PATH = path.join(ROOT, 'public', 'build.json')
const EXCLUDE = new Set(['build.json', 'build.ts'])

async function walk(dir) {
  const out = []
  for (const entry of await fs.readdir(dir, { withFileTypes: true })) {
    const p = path.join(dir, entry.name)
    if (entry.isDirectory()) out.push(...(await walk(p)))
    else if (!EXCLUDE.has(entry.name)) out.push(p)
  }
  return out
}

const hash = crypto.createHash('sha256')
for (const dir of ['src', 'public']) {
  const files = (await walk(path.join(ROOT, dir))).sort()
  for (const f of files) {
    hash.update(path.relative(ROOT, f))
    hash.update(await fs.readFile(f))
  }
}
const id = hash.digest('hex').slice(0, 12)

const tsSource = fss.existsSync(BUILD_TS)
  ? await fs.readFile(BUILD_TS, 'utf8')
  : `export const BUILD_ID = ''\n`
const updated = tsSource.replace(/export const BUILD_ID = '[^']*'/, `export const BUILD_ID = '${id}'`)
if (updated === tsSource && !tsSource.includes(`'${id}'`)) {
  throw new Error('BUILD_ID line not found in src/game/build.ts')
}
await fs.writeFile(BUILD_TS, updated)
await fs.writeFile(JSON_PATH, `{ "v": "${id}" }\n`)
console.log(`build stamp: ${id} (src/game/build.ts + public/build.json)`)
