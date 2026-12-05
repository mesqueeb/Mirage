import { spawnSync } from 'node:child_process'
import { cpSync, existsSync, mkdirSync, mkdtempSync, readFileSync, readdirSync, rmSync, symlinkSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { basename, dirname, join, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'

const root = resolve(dirname(fileURLToPath(import.meta.url)), '../..')
const platforms = ['macos', 'ios', 'visionos']
const platformLabels = ['macOS', 'iOS', 'visionOS']
const args = process.argv.slice(2)
const requestedExample = args.find(arg => arg.startsWith("--example="))?.slice("--example=".length)
const platformArgs = args.filter(arg => !arg.startsWith("--example="))
const selected = platformArgs.length ? platformArgs : platforms
if (selected.some(p => !platforms.includes(p) && p !== '--readme-only') || (selected.includes('--readme-only') && selected.length !== 1)) {
  throw new Error('Usage: npm run examples -- [macos ios visionos | --readme-only] [--example=Component/Concept]')
}
const readmeOnly = selected.includes('--readme-only')
const output = join(root, '.github/examples')
const work = mkdtempSync(join(tmpdir(), 'mirage-examples-'))
const capture = join(work, 'captures')
mkdirSync(capture)
const sleep = ms => new Promise(resolve => setTimeout(resolve, ms))

function run(command, args, options = {}) {
  const result = spawnSync(command, args, { cwd: root, encoding: 'utf8', stdio: 'inherit', timeout: 300_000, ...options })
  if (result.error || result.status !== 0) {
    throw new Error(`${command} ${args.join(' ')} failed: ${result.error?.message ?? result.stderr ?? result.status}`)
  }
  return result.stdout
}
function query(command, args) {
  return run(command, args, { stdio: ['ignore', 'pipe', 'pipe'] })
}
function walk(directory) {
  return readdirSync(directory, { withFileTypes: true }).flatMap(entry => {
    const path = join(directory, entry.name)
    return entry.isDirectory() ? walk(path) : [path]
  })
}
const sources = walk(join(root, 'Sources')).filter(file => file.endsWith('.swift')).sort()
const examples = sources.filter(file => /^Examples(?:\.\d+)?$/.test(basename(dirname(file)))).map(file => {
  const examplesFolder = basename(dirname(file))
  const component = basename(dirname(dirname(file)))
  const priority = examplesFolder === 'Examples' ? Infinity : Number(examplesFolder.split('.')[1])
  const filename = basename(file, '.swift')
  const name = filename.replace(/^\d+-/, '').replace(new RegExp(`^${component}-`), '')
  const type = `${component}_${name}`
  if (!/^\w+$/.test(type)) throw new Error(`Invalid example filename: ${file}`)
  const source = readFileSync(file, 'utf8')
  if (!new RegExp(`\\bstruct\\s+${type}\\b`).test(source)) throw new Error(`${file} must declare ${type}: View`)
  const description = source.match(/^\/\/\/ (.+)$/m)?.[1]
  return { component, name, type, id: `${component}/${name}`, priority, order: `${component}/${filename}`, description }
}).sort((a, b) => (a.priority === b.priority ? 0 : a.priority - b.priority) || (a.order < b.order ? -1 : a.order > b.order ? 1 : 0))
if (!examples.length) throw new Error('No examples found')
if (new Set(examples.map(e => e.id)).size !== examples.length) throw new Error('Duplicate example names')

const captureExamples = requestedExample ? examples.filter(e => e.id === requestedExample) : examples
if (!captureExamples.length) throw new Error(`Unknown example: ${requestedExample}`)
const captureFolder = basename(work)
const registry = `import SwiftUI
#if os(iOS)
import Mirage
#endif
let captureFolder = "${captureFolder}"
let exampleNames = [${captureExamples.map(e => JSON.stringify(e.id)).join(', ')}]
let nativeStateExampleNames = [${captureExamples.filter(e => e.component === "MButton" && e.name.startsWith("States")).map(e => JSON.stringify(e.id)).join(", ")}] as [String]
@MainActor @ViewBuilder func makeExample(_ name: String) -> some View {
  switch name {
${examples.map(e => `  case "${e.id}": ${e.type}()`).join('\n')}
  default: fatalError("Unknown example: \\(name)")
  }
}
`
const registryFile = join(work, 'Registry.swift')
writeFileSync(registryFile, registry)
const renderer = join(root, 'scripts/examples/Render.swift')

function appBundle(directory, platform) {
  const app = join(directory, 'MirageExamples.app')
  const mac = platform === 'macos'
  const contents = mac ? join(app, 'Contents') : app
  const exe = join(contents, mac ? 'MacOS/MirageExamples' : 'MirageExamples')
  mkdirSync(dirname(exe), { recursive: true })
  writeFileSync(join(contents, 'Info.plist'), `<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleExecutable</key><string>MirageExamples</string>
<key>CFBundleIdentifier</key><string>com.mirage.examples</string>
<key>CFBundleName</key><string>MirageExamples</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleVersion</key><string>1</string>
<key>CFBundleShortVersionString</key><string>1.0</string>
${mac ? '' : '<key>MinimumOSVersion</key><string>2.0</string><key>UIDeviceFamily</key><array><integer>7</integer></array><key>CFBundleSupportedPlatforms</key><array><string>XRSimulator</string></array><key>UILaunchScreen</key><dict/>'}
</dict></plist>`)
  const sdk = mac ? 'macosx' : 'xrsimulator'
  const target = mac ? `${query('uname', ['-m']).trim()}-apple-macos15.0` : 'arm64-apple-xros2.0-simulator'
  run('xcrun', ['--sdk', sdk, 'swiftc', '-swift-version', '6', '-parse-as-library', '-target', target, '-sdk', query('xcrun', ['--sdk', sdk, '--show-sdk-path']).trim(), '-module-name', 'MirageExamples', ...sources, registryFile, renderer, '-o', exe])
  run('codesign', ['--force', '--sign', '-', app])
  return app
}

function macOS() {
  const app = appBundle(join(work, 'mac'), 'macos')
  const executable = join(work, 'mac-render')
  cpSync(join(app, 'Contents/MacOS/MirageExamples'), executable)
  run(executable, [capture, '--static'])
  if (captureExamples.some(e => e.component === 'MButton' && e.name.startsWith('States'))) run('open', ['-n', '-W', app, '--args', capture])
}

function simDevice(platform) {
  const devices = JSON.parse(query('xcrun', ['simctl', 'list', 'devices', 'available', '-j'])).devices
  const prefix = platform === 'visionos' ? 'xrOS' : 'iOS'
  const candidates = Object.entries(devices).filter(([runtime]) => runtime.includes(`SimRuntime.${prefix}-`)).sort(([a], [b]) => b.localeCompare(a, 'en', { numeric: true })).flatMap(([, list]) => list.filter(d => platform === 'visionos' || d.name.startsWith('iPhone')))
  const override = process.env[platform === 'visionos' ? 'MIRAGE_VISION_SIMULATOR' : 'MIRAGE_IOS_SIMULATOR']
  const device = override ? candidates.find(d => d.udid === override) : candidates.find(d => d.state === 'Booted') ?? candidates[0]
  if (override && !device) throw new Error(`Simulator not found: ${override}`)
  if (!device) return
  if (device.state !== 'Booted') run('xcrun', ['simctl', 'boot', device.udid])
  run('xcrun', ['simctl', 'bootstatus', device.udid, '-b'])
  return device.udid
}

async function waitFor(file, timeout = 30_000) {
  const start = Date.now()
  while (!existsSync(file)) {
    if (Date.now() - start > timeout) throw new Error(`Timed out waiting for ${file}`)
    await sleep(200)
  }
}

async function iOS() {
  const device = process.env.MIRAGE_IOS_DEVICE
  const simulator = device ? undefined : simDevice('ios')
  let physical = device
  if (!simulator && !physical) {
    const json = join(work, 'devices.json')
    run('xcrun', ['devicectl', 'list', 'devices', '--json-output', json])
    const connected = JSON.parse(readFileSync(json)).result.devices.filter(d =>
      d.hardwareProperties?.deviceType === 'iPhone' && d.connectionProperties?.tunnelState === 'connected' && d.connectionProperties?.transportType === 'wired')
    if (connected.length !== 1) throw new Error('Connect one unlocked iPhone by USB, set MIRAGE_IOS_DEVICE, or install an iOS simulator runtime.')
    physical = connected[0].identifier
  }
  const projectRoot = join(work, 'ios')
  mkdirSync(projectRoot)
  cpSync(join(root, 'Package.swift'), join(projectRoot, 'Package.swift'))
  symlinkSync(join(root, 'Sources'), join(projectRoot, 'Sources'))
  symlinkSync(join(root, 'Tests'), join(projectRoot, 'Tests'))
  cpSync(join(root, 'MirageDesert'), join(projectRoot, 'MirageDesert'), { recursive: true })
  const appSource = join(projectRoot, 'MirageDesert/MirageDesert')
  cpSync(renderer, join(appSource, 'MirageDesertApp.swift'))
  writeFileSync(join(appSource, 'ExampleRegistry.swift'), registry)
  const build = join(work, 'ios-build')
  const bundle = 'mesqueeb.MirageDesert'
  run('xcodebuild', ['-project', join(projectRoot, 'MirageDesert/MirageDesert.xcodeproj'), '-scheme', 'MirageDesert', '-configuration', 'Debug', '-destination', simulator ? `id=${simulator}` : 'generic/platform=iOS', '-derivedDataPath', build, 'build', '-quiet'])
  const app = join(build, 'Build/Products', simulator ? 'Debug-iphonesimulator' : 'Debug-iphoneos', 'MirageDesert.app')
  if (simulator) {
    run('xcrun', ['simctl', 'install', simulator, app])
    const container = query('xcrun', ['simctl', 'get_app_container', simulator, bundle, 'data']).trim()
    const folder = join(container, 'Documents', captureFolder)
    rmSync(folder, { recursive: true, force: true })
    run('xcrun', ['simctl', 'launch', '--terminate-running-process', simulator, bundle])
    try {
      await waitFor(join(folder, 'complete'), 15_000 + captureExamples.length * 3000)
      cpSync(folder, capture, { recursive: true })
    } finally {
      spawnSync('xcrun', ['simctl', 'terminate', simulator, bundle])
    }
  } else {
    run('xcrun', ['devicectl', 'device', 'install', 'app', '--device', physical, app])
    const unlockDeadline = Date.now() + 60_000
    while (query('xcrun', ['devicectl', 'device', 'info', 'lockState', '--device', physical, '--timeout', '5']).includes('passcodeRequired: true')) {
      if (Date.now() > unlockDeadline) throw new Error('Unlock the connected iPhone and rerun the screenshot generator.')
      console.log('Waiting for the connected iPhone to be unlocked…')
      await sleep(2000)
    }
    run('xcrun', ['devicectl', 'device', 'process', 'launch', '--device', physical, '--terminate-existing', bundle])
    const copy = (source, destination) => spawnSync('xcrun', ['devicectl', 'device', 'copy', 'from', '--device', physical, '--domain-type', 'appDataContainer', '--domain-identifier', bundle, '--source', source, '--destination', destination, '--timeout', '15'], { stdio: 'ignore', timeout: 20_000 })
    const deadline = Date.now() + 20_000 + captureExamples.length * 3000
    while (true) {
      await sleep(1000)
      const result = copy(`Documents/${captureFolder}/complete`, join(work, 'complete'))
      if (result.status === 0) break
      if (Date.now() > deadline) throw new Error('iOS capture did not finish. Keep the connected iPhone unlocked.')
    }
    for (const e of captureExamples) {
      const dest = join(capture, e.id, 'ios.png')
      mkdirSync(dirname(dest), { recursive: true })
      if (copy(`Documents/${captureFolder}/${e.id}/ios.png`, dest).status !== 0) throw new Error(`Could not retrieve ${e.id} from iPhone`)
    }
  }
}

function markerCrop(file) {
  const [width, height] = query('magick', ['identify', '-format', '%w %h', file]).trim().split(' ').map(Number)
  const result = spawnSync('magick', [file, '-alpha', 'off', '-depth', '8', 'rgb:-'], { maxBuffer: width * height * 3 + 1024 })
  if (result.status !== 0) throw new Error('Cannot read calibration screenshot')
  const data = result.stdout
  let left = width, top = height, right = 0, bottom = 0, count = 0
  for (let y = 0; y < height; y++) {
    for (let x = 0; x < width; x++) {
      const i = (y * width + x) * 3
      if (data[i] > 160 && data[i + 1] < 90 && data[i + 2] > 160) {
        left = Math.min(left, x); right = Math.max(right, x)
        top = Math.min(top, y); bottom = Math.max(bottom, y)
        count++
      }
    }
  }
  if (count < 30 || right - left < 100 || bottom - top < 50) throw new Error('Could not locate visionOS calibration marks. Keep the simulator facing the app window.')
  const marginX = Math.round((right - left) * 0.17)
  const marginY = Math.round((right - left) * 0.10)
  const x = Math.max(0, left - marginX), y = Math.max(0, top - marginY)
  return `${Math.min(width, right + marginX) - x}x${Math.min(height, bottom + marginY) - y}+${x}+${y}`
}

async function visionOS() {
  const sim = simDevice('visionos')
  if (!sim) throw new Error('Install a visionOS simulator runtime in Xcode.')
  const app = appBundle(join(work, 'vision'), 'visionos')
  const bundle = 'com.mirage.examples'
  run('xcrun', ['simctl', 'install', sim, app])
  const container = query('xcrun', ['simctl', 'get_app_container', sim, bundle, 'data']).trim()
  const docs = join(container, 'Documents')
  mkdirSync(docs, { recursive: true })
  for (const e of captureExamples) {
    console.log(`visionOS: ${e.id}`)
    rmSync(join(docs, 'capture'), { force: true })
    rmSync(join(docs, 'ready'), { force: true })
    run('xcrun', ['simctl', 'launch', '--terminate-running-process', sim, bundle, e.id])
    try {
      const calibration = join(work, 'calibration.png')
      await sleep(8000)
      run('xcrun', ['simctl', 'io', sim, 'screenshot', calibration])
      const geometry = markerCrop(calibration)
      writeFileSync(join(docs, 'capture'), '')
      await waitFor(join(docs, 'ready'))
      const full = join(work, 'vision-full.png')
      run('xcrun', ['simctl', 'io', sim, 'screenshot', full])
      const dest = join(capture, e.id, 'visionos.png')
      mkdirSync(dirname(dest), { recursive: true })
      run('magick', [full, '-crop', geometry, '+repage', '-resize', '560x', dest])
    } finally {
      spawnSync('xcrun', ['simctl', 'terminate', sim, bundle])
    }
  }
}

function updateReadme(allowMissing = false) {
  const lines = ['## Components', '']
  let component
  for (const e of examples) {
    if (e.component !== component) {
      component = e.component
      lines.push(`### ${component}`, '')
    }
    const title = e.name.replace(/([a-z0-9])([A-Z])/g, '$1 $2')
    lines.push(`#### ${title}`, '')
    if (e.description) lines.push(e.description, '')
    lines.push('<table>', '  <thead>', '    <tr>', ...platformLabels.map(label => `      <th align="center">${label}</th>`), '    </tr>', '  </thead>', '  <tbody>', '    <tr>')
    for (const [i, platform] of platforms.entries()) {
      const path = `.github/examples/${e.id}/${platform}.png`
      if (existsSync(join(root, path))) {
        lines.push(`      <td align="center" valign="top"><img src="${path}" alt="${component} ${title.toLowerCase()} on ${platformLabels[i]}" width="240" /></td>`)
      } else {
        if (!allowMissing) throw new Error(`Missing screenshot: ${path}`)
        lines.push('      <td align="center" valign="top">Not captured</td>')
      }
    }
    lines.push('    </tr>', '  </tbody>', '</table>', '')
  }
  const file = join(root, 'README.md')
  const old = readFileSync(file, 'utf8')
  const start = old.indexOf('## Components\n')
  if (start < 0) throw new Error('README must have a ## Components heading')
  const rest = old.slice(start + '## Components\n'.length)
  const end = rest.search(/^## /m)
  writeFileSync(file, old.slice(0, start) + lines.join('\n') + (end < 0 ? '' : '\n' + rest.slice(end)))
}

try {
  console.log(`Discovered ${examples.length} examples: ${examples.map(e => e.id).join(', ')}`)
  if (!readmeOnly) {
    if (selected.includes('macos')) macOS()
    if (selected.includes('ios')) await iOS()
    if (selected.includes('visionos')) await visionOS()
    const assets = captureExamples.flatMap(e => selected.map(platform => {
      const path = join(e.id, `${platform}.png`)
      const source = join(capture, path)
      if (!existsSync(source)) throw new Error(`Missing screenshot: ${source}`)
      return { source, dest: join(output, path) }
    }))
    const normalized = join(work, 'normalized')
    mkdirSync(normalized)
    for (const [i, asset] of assets.entries()) {
      run('magick', [asset.source, '-resize', '560x', '-strip', join(normalized, `${i}.png`)])
    }
    for (const [i, asset] of assets.entries()) {
      mkdirSync(dirname(asset.dest), { recursive: true })
      cpSync(join(normalized, `${i}.png`), asset.dest)
    }
  }
  const complete = examples.every(e => platforms.every(platform => existsSync(join(output, e.id, `${platform}.png`))))
  updateReadme(!readmeOnly && selected.length < platforms.length)
  console.log(complete ? 'Updated README.md' : 'Updated README.md with pending platforms marked as not captured.')
  rmSync(work, { recursive: true, force: true })
} catch (error) {
  console.error(error.message)
  console.error(`Capture files retained at ${work}`)
  process.exitCode = 1
}
