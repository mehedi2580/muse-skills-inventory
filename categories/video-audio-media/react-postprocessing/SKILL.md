---
name: react-postprocessing
description: "Post-processing effects for React Three Fiber — @react-three/postprocessing (pmndrs/react-postprocessing), the declarative React wrapper around the postprocessing library. EffectComposer, Bloom, DepthOfField, ChromaticAberration, Vignette, Noise, SSAO, N8AO, GodRays, Outline, SelectiveBloom, SMAA/FXAA, ToneMapping, and custom effects via createEffectComponent. Use when adding bloom, glow, depth of field, film grain, vignette, outlines, ambient occlusion, or any fullscreen visual effect to an R3F scene, or when debugging why an effect is not rendering."
---

# React Postprocessing

`@react-three/postprocessing` is a [postprocessing](https://github.com/pmndrs/postprocessing) wrapper for [@react-three/fiber](https://github.com/pmndrs/react-three-fiber). It turns post-processing effects into declarative React components inside `<EffectComposer>`, saving hundreds of lines of imperative pass-chaining code for a straightforward effects chain. It is not (yet) meant for complex orchestration of effects.

**Version pinned:** `@react-three/postprocessing@3.2.2` (Nov 2026). Peer dependencies: `@react-three/fiber >= 9.7.0`, `postprocessing ^6.36.0`, `react ^19.0.0`, `three >= 0.156.0`. v3 is React 19 / R3F 9 only — on React 18, stay on v2 (`@react-three/postprocessing@2.x`) with R3F 8.

**Official docs:** https://react-postprocessing.docs.pmnd.rs/ · Repo: https://github.com/pmndrs/react-postprocessing · Underlying library docs: https://pmndrs.github.io/postprocessing/public/docs/ · Live demos (each with full source): https://pmndrs.github.io/examples/

## Why this library (vs three/examples/jsm/postprocessing)

From the upstream `postprocessing` library: it provides an `EffectPass` which automatically organizes and merges any given combination of effects, minimizing render operations so many effects can be combined without the performance penalties of traditional pass chaining. Every effect can also choose its own blend function. All fullscreen render operations use a single triangle that fills the screen (not a quad), which harmonizes with modern GPU rasterization patterns.

It also supports gamma correction out of the box, plus WebGL2 MSAA — react-postprocessing's default — so you get crisp results without jagged edges.

## Install

```bash
npm install @react-three/postprocessing
```

`postprocessing` itself is installed as a dependency; import enums and effect classes (`BlendFunction`, `KernelSize`, `GlitchMode`, `ToneMappingMode`, `Resolution`, …) from `'postprocessing'`, and components from `'@react-three/postprocessing'`.

## Basic usage

`<EffectComposer>` must wrap all your effects, and it lives inside `<Canvas>` alongside the scene contents:

```jsx
import { Bloom, DepthOfField, EffectComposer, Noise, Vignette } from '@react-three/postprocessing'
import { Canvas } from '@react-three/fiber'

function App() {
  return (
    <Canvas>
      {/* Your regular scene contents go here, like always ... */}
      <EffectComposer>
        <DepthOfField focusDistance={0} focalLength={0.02} bokehScale={2} height={480} />
        <Bloom luminanceThreshold={0} luminanceSmoothing={0.9} height={300} />
        <Noise opacity={0.02} />
        <Vignette eskil={false} offset={0.1} darkness={1.1} />
      </EffectComposer>
    </Canvas>
  )
}
```

**Effect order matters:** children are applied top to bottom, as a stacked pipeline. Put blur/field effects (DepthOfField) before color/film effects (Noise, Vignette) in the usual cinematic chain.

## EffectComposer props

```jsx
<EffectComposer
  enabled?: boolean
  depthBuffer?: boolean
  enableNormalPass?: boolean   // needed by SSAO (not by N8AO)
  stencilBuffer?: boolean
  autoClear?: boolean          // must be false for Outline and GodRays
  autoRenderToScreen?: boolean // set false when rendering to your own target (e.g. via a trailing CopyPass)
  multisampling?: number       // MSAA sample count, default 4. Set to 0 to disable, e.g. when using SMAA or FXAA
  frameBufferType?: TextureDataType
  resolutionScale?: number     // for effects that support DepthDownsamplingPass
  renderPriority?: number
  camera?: THREE.Camera
  scene?: THREE.Scene
  renderPass?: (scene, camera) => Pass  // override the initial scene-render pass
  mergeMode?: 'auto' | 'all' | 'none'  // default 'auto'
>
```

Merging: `'auto'` (default) merges consecutive effects into one pass, keeping at most one convolution effect (e.g. DepthOfField) per pass. `'all'` merges without that limit — only enable it if you've verified your combination works, since multiple convolution effects sharing a pass throws at render time. `'none'` gives every effect its own pass.

### EffectGroup

`EffectComposer` groups effects into passes automatically based on JSX adjacency. `<EffectGroup>` groups specific effects into one pass explicitly and gives the whole pass a cheap `enabled` toggle (no reconstruction, so it's cheap to flip every frame):

```jsx
<EffectComposer>
  <Bloom />
  <EffectGroup enabled={showVignetteAndNoise}>
    <Vignette />
    <Noise />
  </EffectGroup>
</EffectComposer>
```

`ref` resolves to the underlying `EffectPass`. Limitation: `EffectGroup` only groups `postprocessing` `Effect`s — standalone passes like `N8AO` can't be grouped this way and take their own `enabled` prop instead.

## Common effects (props with defaults)

Every effect supports `blendFunction` (from `postprocessing`'s `BlendFunction`) and `opacity` (default `1`).

### Bloom — glow on bright areas

```jsx
import { Bloom } from '@react-three/postprocessing'
import { KernelSize, Resolution } from 'postprocessing'

<Bloom
  intensity={1.0}
  kernelSize={KernelSize.LARGE}
  luminanceThreshold={0.9}   // raise to mask out darker elements
  luminanceSmoothing={0.025} // range [0, 1]
  mipmapBlur={false}         // default is true; mipmap blur is cheaper and usually looks better
  resolutionX={Resolution.AUTO_SIZE}
  resolutionY={Resolution.AUTO_SIZE}
/>
```

With `mipmapBlur`, `radius` (default `0.85`) and `levels` (default `8`) control the blur; `resolutionScale` (default `0.5`) is ignored when `mipmapBlur` is on.

**Selective bloom, the cheap way:** Bloom is selective by default — control it on the materials, not the pass, by lifting their colors out of the 0–1 range. A `luminanceThreshold` of `1` means nothing glows out of the box, only the materials you pick. For this to work `toneMapped` must be `false` on the materials, because tone mapping clamps colors between 0 and 1 again:

```jsx
<Bloom mipmapBlur luminanceThreshold={1} />

// ❌ will not glow, same as RGB [1,0,0]
<meshStandardMaterial color="red" />

// ✅ will glow, same as RGB [2,0,0]
<meshStandardMaterial emissive="red" emissiveIntensity={2} toneMapped={false} />

// ❌ will not glow — tone-mapping clamps colors between 0 and 1
<meshBasicMaterial color={[2, 0, 0]} />

// ✅ will glow, same as RGB [2,0,0]
<meshBasicMaterial color={[2, 0, 0]} toneMapped={false} />
```

### DepthOfField — bokeh blur

```jsx
<DepthOfField
  focusDistance={3} // where to focus, in world units (default 3)
  focusRange={2}    // depth range that stays in focus, in world units (default 2)
  bokehScale={2}    // bokeh size (default 1)
/>
```

`target` (a `Vector3` world position) overrides `focusDistance`. `focalLength`, `worldFocusDistance`, `worldFocusRange`, `width`, `height`, and `blur` are deprecated. `resolutionScale` defaults to `0.5`.

**Autofocus** extends DepthOfField with automatic focus picking (based on ektogamat/AutoFocusDOF). `<Autofocus />` with no props just works; props: `target` (world position), `mouse` (default `false` — focus follows the pointer), `debug`, `manual` (default `false`), `smoothTime` (default `0.25`). Its ref exposes `{ dofRef, hitpoint, update(delta, updateTarget) }`; with `manual`, call `update(delta, false)` yourself per frame and damp the target yourself.

### ChromaticAberration — color fringing

```jsx
<ChromaticAberration
  blendFunction={BlendFunction.NORMAL}
  offset={[0.02, 0.002]} // default [0.001, 0.0005]
  radialModulation={false} // scales offset by distance from screen center
  modulationOffset={0.15}  // only with radialModulation, 0 to 1
/>
```

### Vignette

```jsx
<Vignette
  offset={0.5}    // default 0.5
  darkness={0.5}  // default 0.5
  eskil={false}   // deprecated — use `technique` (VignetteTechnique) instead
  blendFunction={BlendFunction.NORMAL}
/>
```

### Noise — film grain

```jsx
<Noise premultiply blendFunction={BlendFunction.ADD} />
// premultiply: whether noise is multiplied with the input color (default false)
// default blendFunction is BlendFunction.SCREEN. Keep opacity low (e.g. 0.02) for subtle grain.
```

### ToneMapping

```jsx
import { ToneMapping } from '@react-three/postprocessing'
import { ToneMappingMode } from 'postprocessing'

<ToneMapping mode={ToneMappingMode.ACES_FILMIC} />
// mode default is ToneMappingMode.AGX
```

The adaptive variant (`adaptive`, `resolution` (default `256`, must be a power of two), `middleGrey` (default `0.6`), `maxLuminance`, `averageLuminance` (default `1`), `adaptationRate` (default `1`)) is deprecated in favor of `mode`; `whitePoint` (default `4`) replaces `maxLuminance`.

### SSAO — screen-space ambient occlusion

Requires `<EffectComposer enableNormalPass>` (SSAO reads the downsampled normals/depth the composer supplies; the old `normalDepthBuffer` prop is deprecated and ignored). For high quality, use two SSAO instances in a row with different radii — one for rough AO, one for fine detail. Render at lower resolution; if rendering at full resolution, disable `depthAwareUpsampling` (default `true`).

```jsx
<SSAO
  blendFunction={BlendFunction.MULTIPLY}
  samples={30}              // shouldn't be a multiple of the ring count
  rings={4}                 // should be a prime number
  distanceThreshold={1.0}   // deprecated in favor of worldDistanceThreshold
  distanceFalloff={0.0}     // deprecated in favor of worldDistanceFalloff
  rangeThreshold={0.5}      // deprecated in favor of worldProximityThreshold
  rangeFalloff={0.1}        // deprecated in favor of worldProximityFalloff
  luminanceInfluence={0.9}
  radius={20}
  intensity={1.0}
  bias={0.5}
/>
```

### N8AO — fast, high-quality AO pass

A self-contained pass wrapping [N8python/n8ao](https://github.com/N8python/n8ao). Unlike SSAO, it does **not** need `enableNormalPass`. It is a standalone pass, not an effect, so it can't go in an `<EffectGroup>` — it has its own `enabled` prop.

```jsx
<N8AO
  enabled={true}
  aoRadius={5}
  distanceFalloff={1}
  intensity={1}
  quality="performance" // 'performance' | 'low' | 'medium' | 'high' | 'ultra'
  aoSamples={16}
  denoiseSamples={4}
  denoiseRadius={12}
  halfRes={false}
  depthAwareUpsampling={true}
  screenSpaceRadius={false}
  renderMode={0} // 0: Combined, 1: AO only, 2: No AO, 3: Split, 4: Split AO
/>
```

### Outline — outlines on selected objects

**Requires `<EffectComposer autoClear={false}>` — without it, outlines don't render at all.**

```jsx
<Outline
  selection={[meshRef1, meshRef2]} // objects that will be outlined
  selectionLayer={10}
  blendFunction={BlendFunction.SCREEN} // use BlendFunction.ALPHA for dark outlines
  edgeStrength={1.0}
  pulseSpeed={0.0} // 0 disables the pulse effect
  visibleEdgeColor={0xffffff}
  hiddenEdgeColor={0x22090a}
  multisampling={0} // WebGL 2 MSAA samples
  resolutionScale={0.5}
  kernelSize={KernelSize.VERY_SMALL}
  blur={false}
  xRay={true} // occluded parts of selected objects stay visible
/>
```

`resolutionX`/`resolutionY`/`resolutionScale` apply at construction only; `width`/`height` update live without reconstructing the effect.

### SelectiveBloom — bloom on selected objects only

If you don't need to limit bloom to a subset of objects, use plain `Bloom` instead — it's faster.

```jsx
<SelectiveBloom
  lights={[lightRef1, lightRef2]} // ⚠️ REQUIRED — all relevant lights
  selection={[meshRef1, meshRef2]}
  selectionLayer={10}
  inverted={false}
  ignoreBackground={false}
  luminanceThreshold={1.0}
  luminanceSmoothing={0.03}
  mipmapBlur={true}
  intensity={1.0}
  radius={0.85} // only with mipmapBlur
  levels={8}    // only with mipmapBlur
/>
```

### GodRays — volumetric light shafts

Needs a mesh as the light origin (the `sun` ref — the mesh must not write depth and must be flagged transparent) and `<EffectComposer autoClear={false}>` for correct occlusion by other objects.

```jsx
<GodRays
  sun={sunRef}
  blendFunction={BlendFunction.SCREEN}
  samples={60}
  density={0.96}
  decay={0.9}
  weight={0.4}
  exposure={0.6}
  clampMax={1}
  kernelSize={KernelSize.SMALL}
  blur={true}
/>
```

### Anti-aliasing: SMAA and FXAA

By default the composer uses WebGL2 MSAA (`multisampling={4}`). Switch it off and use SMAA when you get artefacts, or need WebGL1. **SMAA is async and relies on Suspense:**

```jsx
import React, { Suspense } from 'react'
import { EffectComposer, SMAA } from '@react-three/postprocessing'

<Suspense fallback={null}>
  <EffectComposer multisampling={0}>
    <SMAA />
  </EffectComposer>
</Suspense>
```

SMAA props: `preset` (`SMAAPreset.MEDIUM`), `edgeDetectionMode` (`EdgeDetectionMode.COLOR`), `predicationMode` (`PredicationMode.DISABLED`).

FXAA is a cheaper, single-pass alternative with lower visual quality: `<FXAA minEdgeThreshold={0.0312} maxEdgeThreshold={0.125} subpixelQuality={0.75} samples={12} />`. Also set `multisampling={0}` on the composer when using FXAA. After FXAA/SMAA or a lowered `resolutionScale`, `<Sharpness sharpness={1} radius={1} />` can bring back crisp detail.

## Selection — picking objects declaratively

Some effects (Outline, SelectiveBloom) select specific objects. `<Selection>` / `<Select>` manage this declaratively instead of juggling refs:

```jsx
<Selection>
  <EffectComposer autoClear={false}>
    <Outline blur edgeStrength={100} />
  </EffectComposer>
  <Select enabled>
    <mesh />
  </Select>
</Selection>
```

- Selection can be nested and grouped; higher-up selections take precedence over lower ones.
- Flip selections or bind them to interactions and state.
- To keep part of an enabled subtree out of the selection, wrap it in `<Select exclude>` — selects nested inside an excluded subtree can still select their own objects.

## Full effect catalog

Wrapped effects (all importable from `'@react-three/postprocessing'`):

| Effect | What it does |
| ------ | ------------ |
| `ASCII` | Scene as ASCII art (`font`, `characters`, `fontSize`, `cellSize`, `color`, `invert`) |
| `Autofocus` | Auto-focus, extends DepthOfField |
| `Bloom` | Glow on bright areas |
| `BrightnessContrast` | `brightness`, `contrast` (each −1 to 1) |
| `ChromaticAberration` | Color fringing |
| `ColorAverage` | Averages each pixel's color channels |
| `ColorDepth` | Posterize — reduces color depth (`bits`, default 16) |
| `Depth` | Visualizes the depth buffer as grayscale (debugging, or input for custom effects) |
| `DepthOfField` | Bokeh depth of field |
| `DotScreen` | Dot pattern (`angle`, `scale`) |
| `FXAA` | Cheap single-pass AA |
| `Glitch` | Sporadic glitch (`delay`, `duration`, `strength`, `mode`, `active`, `ratio`) |
| `GodRays` | Volumetric light shafts from a sun mesh |
| `Grid` | Grid overlay (`scale`, `lineWidth`) |
| `Halftone` | RGB halftone print (`shape`: Dot/Ellipse/Line/Square, `radius`, `rotateR/G/B`, `scatter`, `greyscale`) |
| `HueSaturation` | Hue/saturation shift in radians |
| `Kuwahara` | Painterly filter, keeps edges sharp (`radius`, `sectorCount` 2–8; cost ≈ `radius × sectorCount × 3` samples/px) |
| `LensDistortion` | Barrel/pincushion distortion (`distortion`, `principalPoint`, `focalLength`, `skew`) |
| `LensFlare` | Lens flare (raycast-based occlusion; `userData={{ lensflare: 'no-occlusion' }}` disables occlusion per object) |
| `Linocut` | High-contrast black-and-white carved-line print look |
| `LUT` | 3D LUT color grading from a lookup texture (`lut` required, `tetrahedralInterpolation`) |
| `Noise` | Film grain |
| `Outline` | Outlines on selected objects |
| `Pixelation` | Pixelation (`granularity`, default 5 in the component; **cannot be merged with convolution effects**) |
| `Ramp` | Linear/radial color gradients and effect masking (`rampType`, `rampStart`, `rampEnd`, `startColor`, `endColor`, `rampBias`, `rampGain`, `rampMask`, `rampInvert`) |
| `Scanline` | CRT scanlines (`density`, default 1.25) |
| `SelectiveBloom` | Bloom on selected objects only |
| `Sepia` | Sepia (`intensity`) |
| `Sharpness` | Sharpening after AA/downscaling (`sharpness`, `radius`) |
| `ShockWave` | Animated shockwave from a 3D point — call `explode()` on its ref to fire it (`position`, `speed`, `maxRadius`, `waveSize`, `amplitude`) |
| `SMAA` | High-quality AA (async, needs Suspense + `multisampling={0}`) |
| `SSAO` | Screen-space ambient occlusion |
| `Texture` | Blends a texture over the scene (`textureSrc` URL, or an already-loaded `texture`) |
| `TiltShift` / `TiltShift2` | Tilt-shift "miniature model" blur; TiltShift2 gives direct start/end/direction control |
| `ToneMapping` | Tone mapping (`mode`, default `ToneMappingMode.AGX`) |
| `Vignette` | Vignette |
| `WaterEffect` | Screen-space water/heat-haze distortion (`factor`) |

Passes (not mergeable effects): `N8AO`, `DepthPicking`.

### DepthPicking

Mounts a `DepthPickingPass` and exposes `readDepth` via ref — renders nothing, updates nothing automatically. Pair with the `useDepthPicking` hook to turn a screen position into a world-space point:

```tsx
const pickRef = useRef<DepthPickingApi>(null)

function Cursor() {
  const getHit = useDepthPicking(pickRef)
  useFrame(async ({ pointer }) => {
    const hit = await getHit(pointer.x, pointer.y) // false if nothing was hit
    if (hit) meshRef.current?.position.copy(hit)
  })
  // ...
}

<EffectComposer>
  <DepthPicking ref={pickRef} />
</EffectComposer>
```

**If you render something at the picked position** (a cursor, a placement preview), give its material `depthWrite={false}` — otherwise the marker gets sampled by the next pick as the closest surface and creeps toward the camera every frame. (`Autofocus`'s own debug markers already do this.)

## Custom effects

Most effects from `postprocessing` are already wrapped. If you need one that isn't, or want to write your own, there are three ways depending on what the effect's constructor needs.

### Zero-arg effects (recommended) — `createEffectComponent`

If the constructor works with zero arguments, `createEffectComponent` gives you a component with live-updating props for free — no `useMemo`/`useDispose` needed, no reconstruction on prop change. This is how the library's own simple effects (`BrightnessContrast`, `ChromaticAberration`, `Noise`, …) are built:

```jsx
import { SomeEffect } from 'postprocessing'
import { createEffectComponent } from '@react-three/postprocessing'

export const SomeEffectComponent = createEffectComponent(SomeEffect)
```

Every constructor option becomes a live prop that updates the existing instance in place; `blendFunction`/`opacity` are supported automatically; `ref` resolves to the effect instance; disposal is handled for you.

For custom defaults (or a constructor that takes a positional argument instead of an options object), wrap it in a thin component — this is how `Pixelation` is built (default `granularity` `5`, not the class's own `30`):

```jsx
import { PixelationEffect } from 'postprocessing'
import { createEffectComponent } from '@react-three/postprocessing'

const PixelationImpl = createEffectComponent(PixelationEffect)

export function Pixelation({ granularity = 5, ...props }) {
  return <PixelationImpl granularity={granularity} {...props} />
}
```

### Effects that need real constructor arguments

Effects whose constructor needs more than zero arguments — e.g. `OutlineEffect(scene, camera, options)` — can't use `createEffectComponent` (it relies on r3f's `extend()`, which always constructs via `new Effect()`). Build these by hand with `useMemo`/`useDispose` and `useLiveDefaults`:

```jsx
import { useMemo } from 'react'
import { SomeEffect } from 'postprocessing'
import { useDispose, useLiveDefaults } from '@react-three/postprocessing'

const LIVE_KEYS = ['someProp', 'anotherProp']

export function SomeEffectComponent({ requiredArg, someProp, anotherProp, ref }) {
  const effect = useMemo(() => new SomeEffect(requiredArg), [requiredArg])

  useLiveDefaults(effect, { someProp, anotherProp }, LIVE_KEYS)
  useDispose(effect)

  return <primitive ref={ref} object={effect} />
}
```

`LIVE_KEYS` should only list options that have a real setter on the class — check the effect's own source. `useLiveDefaults` resets a prop to the effect's constructor-time default when it's removed, and only calls the setter when the resolved value actually changed (some setters have side effects beyond storing the value). See `Outline.tsx` in the repo for a real example, including piercing into a nested property like `blendMode.blendFunction`.

### Writing a brand new effect

Extend `Effect` from `postprocessing` and wrap the result the same way as any other zero-arg effect:

```jsx
import { Effect } from 'postprocessing'
import { Uniform } from 'three'
import { createEffectComponent } from '@react-three/postprocessing'

const fragmentShader = `some_shader_code`

class MyCustomEffect extends Effect {
  constructor({ param = 0.1 } = {}) {
    super('MyCustomEffect', fragmentShader, {
      uniforms: new Map([['param', new Uniform(param)]]),
    })
  }

  update(renderer, inputBuffer, deltaTime) {
    // read/write per-frame state on `this` (e.g. this.uniforms.get('param').value = ...),
    // never on a module-level variable — that would be shared across every instance
  }
}

export const MyCustomEffectComponent = createEffectComponent(MyCustomEffect)
```

## Common patterns

**Cinematic finishing chain** (the README example): `DepthOfField` → `Bloom` → `Noise` (low opacity) → `Vignette`.

**Toggling an effect group at runtime:** wrap the group in `<EffectGroup enabled={...}>` — cheap, no reconstruction. For a single effect, conditional rendering works but reconstructs it; prefer the `enabled` prop where one exists (`EffectComposer`, `EffectGroup`, `N8AO`, `Glitch` via `active`).

**Animating an effect over time:** drive props from `useFrame` via a ref to the effect instance, or from React state. For one-shot triggers (e.g. `ShockWave`), keep a ref and call its method (`ref.current?.explode()`).

**Performance:** post-processing passes are GPU-expensive, especially on mobile. Keep the effect count minimal, gate expensive combinations (bloom + DOF together) behind a quality check, and use `resolutionScale` / lower `resolutionX`/`resolutionY` on blur-heavy effects. Prefer `mipmapBlur` on Bloom (default on) over kernel blur. Prefer plain `Bloom` over `SelectiveBloom` when you don't need object selection.

## Common pitfalls

- **Outline renders nothing:** you forgot `<EffectComposer autoClear={false}>`.
- **GodRays occlude wrong:** also needs `<EffectComposer autoClear={false}>`, and the sun mesh must not write depth and must be flagged transparent.
- **Bloom makes everything glow / nothing glows:** with `luminanceThreshold={1}` only materials with colors above 1 glow — and only with `toneMapped={false}` on those materials, otherwise tone mapping clamps them back to 1.
- **SMAA crashes or renders nothing:** it's async — wrap the composer in `<Suspense>` and set `multisampling={0}` on the composer (MSAA and SMAA together cause artefacts).
- **"Multiple convolution effects" error at render time:** two convolution effects (e.g. DepthOfField + another blur) ended up in one merged pass. Keep the default `mergeMode="auto"`, which prevents this; don't use `mergeMode="all"` unless you've verified the combination.
- **Pixelation + DepthOfField in one pass:** Pixelation cannot be merged with convolution effects — the docs warn about this explicitly.
- **SSAO looks wrong / no AO:** SSAO needs `enableNormalPass` on the composer; N8AO does not. Don't confuse the two.
- **DepthOfField props from old tutorials:** `focalLength`, `worldFocusDistance`, `worldFocusRange`, `width`, `height`, and `blur` are deprecated — use `focusDistance` / `focusRange` / `bokehScale` / `target`.
- **Version mismatch:** v3 requires React 19 and R3F 9. On React 18 / R3F 8, install v2 instead.
- **DepthPicking marker creeps toward the camera:** the marker's material needs `depthWrite={false}`.
- **Importing enums from the wrong package:** `BlendFunction`, `KernelSize`, `Resolution`, `GlitchMode`, `ToneMappingMode`, `SMAAPreset`, `EdgeDetectionMode` come from `'postprocessing'`, not from `'@react-three/postprocessing'`.

## Links

- Docs: https://react-postprocessing.docs.pmnd.rs/
- Repo: https://github.com/pmndrs/react-postprocessing
- Underlying `postprocessing` library: https://github.com/pmndrs/postprocessing — docs: https://pmndrs.github.io/postprocessing/public/docs/
- Live demos with full source: https://pmndrs.github.io/examples/
- Three.js Journey lesson (R3F post-processing): https://threejs-journey.com/lessons/post-processing-with-r3f
