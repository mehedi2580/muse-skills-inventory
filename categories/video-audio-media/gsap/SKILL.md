---
name: gsap
description: GSAP (GreenSock Animation Platform) — the industry-standard JavaScript animation library for the web. Use when animating DOM/SVG elements, building timelines, scroll-driven animation, parallax, pinned sections, or when the user asks for a JavaScript animation library, web animation, or motion in React/Vue/Svelte/vanilla JS. Hub skill: routes to the official topic skills (gsap-core, gsap-timeline, gsap-scrolltrigger, gsap-plugins, gsap-utils, gsap-react, gsap-frameworks, gsap-performance) for detailed guidance.
license: MIT
---

# GSAP (GreenSock Animation Platform)

GSAP is a framework-agnostic JavaScript animation library: it animates DOM/SVG elements, canvas, and plain JS objects in any framework (React, Vue, Svelte, Nuxt, vanilla JS) or none. It powers Webflow Interactions. The core is small and dependency-free; everything else is a plugin.

**Source:** the detailed topic skills installed alongside this one are the official GreenSock skills from https://github.com/greensock/gsap-skills (MIT). This hub skill summarizes the core and routes to them.

## Licensing — fully free

GSAP is **fully free, including all plugins, for commercial use** (verified against the current docs at https://gsap.com/docs/v3/Installation/, Nov 2026). Since Webflow acquired GreenSock, Club GSAP is no longer a paid tier: formerly Club-only plugins (SplitText, MorphSVG, ScrollSmoother, etc.) are all in the public `gsap` npm package. The private `npm.greensock.com` registry is no longer maintained — never generate an `.npmrc` with a GreenSock auth token or tell users to sign up for Club GSAP. Use GSAP **version 3.13 or later** for the free all-plugins package.

## Install

```bash
npm install gsap
```

```js
import { gsap } from "gsap";
// Plugins are imported from the same package and registered once:
import { ScrollTrigger } from "gsap/ScrollTrigger";
gsap.registerPlugin(ScrollTrigger);
```

CDN (script tag) also works — core + plugins are plain JS files; see the install helper at https://gsap.com/docs/v3/Installation/. With a bundler, always `registerPlugin()` explicitly so tree-shaking doesn't drop plugins. Registering a plugin multiple times is harmless.

For React, also install the official hook package: `npm install @gsap/react` (see `gsap-react`).

## Quick start

```js
// Single tween: animate .box to x: 100 over 1s with an ease
gsap.to(".box", { x: 100, duration: 1, ease: "power2.out" });

// From a starting state, and fromTo for both ends
gsap.from(".card", { opacity: 0, y: 40, duration: 0.6 });
gsap.fromTo(".hero", { scale: 0.9 }, { scale: 1, duration: 0.8 });

// Stagger a group
gsap.to(".item", { opacity: 1, y: 0, stagger: 0.1, duration: 0.5 });

// Sequence with a timeline
const tl = gsap.timeline();
tl.to(".a", { x: 100, duration: 1 })
  .to(".b", { y: 50, duration: 0.5 }, "-=0.25"); // overlap by 0.25s

// Scroll-linked animation
gsap.to(".panel", {
  xPercent: -100,
  scrollTrigger: { trigger: ".track", scrub: true, pin: true }
});
```

## Topic skills — use the right one

| Skill | Covers |
|---|---|
| `gsap-core` | `gsap.to()` / `from()` / `fromTo()`, easing, duration, stagger, defaults, `gsap.matchMedia()` (responsive, `prefers-reduced-motion`) |
| `gsap-timeline` | `gsap.timeline()`, position parameter, labels, nesting, playback control |
| `gsap-scrolltrigger` | ScrollTrigger: scroll-linked tweens, pinning, scrub, snap, triggers |
| `gsap-plugins` | All plugins: Flip, Draggable, Inertia, Observer, SplitText, ScrambleText, ScrollSmoother, ScrollToPlugin, DrawSVG/MorphSVG/MotionPath, physics, CustomEase/EasePack/CustomWiggle/CustomBounce, GSDevTools |
| `gsap-utils` | `gsap.utils`: clamp, mapRange, normalize, interpolate, random, snap, toArray, wrap, pipe |
| `gsap-react` | `@gsap/react` `useGSAP()` hook, refs, `gsap.context()`, cleanup, React 18 Strict Mode, SSR safety |
| `gsap-frameworks` | Vue/Nuxt, Svelte/SvelteKit lifecycle, scoping, cleanup on unmount |
| `gsap-performance` | 60fps: prefer transforms/opacity, avoid layout thrashing, `will-change`, batching |

## Core concepts

- **Tween** — one animation of one or more targets from current values to new values (`to`), from given values to current (`from`), or between explicit values (`fromTo`). Targets can be selector strings, elements, arrays, or plain objects.
- **Timeline** — a container that sequences tweens; position parameter controls overlap (`"<"`, `">"`, `"-=0.25"`, labels).
- **Ease** — the acceleration curve (`"power2.out"` is the default-ish workhorse; `"none"` is linear). EasePack adds many more.
- **Plugins** — extend GSAP (scroll, drag, text, SVG, physics). Import + `gsap.registerPlugin()` once.
- **Cleanup** — kill/revert tweens and ScrollTriggers when a component unmounts or a page changes, or use `gsap.context()` / `useGSAP()` which handle it (see `gsap-react`, `gsap-frameworks`).

## Common pitfalls

- **Forgetting `registerPlugin()`** with a bundler: plugins get tree-shaken away or silently do nothing. Register explicitly, ideally in one central module.
- **Animating layout properties** (`width`, `height`, `top`, `left`, `margin`) causes jank — animate transforms (`x`, `y`, `scale`, `rotation`) and `opacity` instead (see `gsap-performance`).
- **React Strict Mode double-mount** creates duplicate animations — use `useGSAP()` or `gsap.context()` with proper cleanup, never bare `useEffect` tweens without a revert (see `gsap-react`).
- **ScrollTrigger measurements going stale** after layout changes (fonts/images loading) — call `ScrollTrigger.refresh()` after content settles.
- **Overlapping tweens fighting over the same property** — GSAP overwrites by default (`overwrite: "auto"`); be deliberate when two tweens target the same element/property.
- **Outdated install advice** — any guide mentioning Club GSAP, a paid membership, or `npm.greensock.com` predates the Webflow acquisition; ignore it.

## Links

- Docs: https://gsap.com/docs/v3/
- Installation: https://gsap.com/docs/v3/Installation/
- Getting started: https://gsap.com/docs/v3/GSAP/
- Official skills repo: https://github.com/greensock/gsap-skills
- Webflow acquisition announcement: https://gsap.com/blog/webflow-GSAP/
