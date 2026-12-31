# Shopify Polaris Design System Reference

Use when the user requests Polaris styling or Shopify branding, or when building Shopify apps, admin interfaces, or merchant-facing products. Sources: [polaris.shopify.com](https://polaris.shopify.com), [@shopify/polaris](https://github.com/Shopify/polaris). Exact token tables, full component CSS, and dark/chart/Tailwind detail live in the detail files at the end — open them when you need a value not below.

Polaris is Shopify's system for merchant experiences in the admin and ecosystem: merchant focus (commerce operators managing stores, orders, products), efficiency in admin workflows, consistency across the admin, WCAG 2.1 AA accessibility, light/dark and responsive adaptability, and content-first clear actionable language over decoration. The look is clean, functional, slightly warm — approachable but professional, for small-to-medium business owners.

## Typography

System font stack only, no custom web font:

```css
font-family: -apple-system, BlinkMacSystemFont, 'San Francisco', 'Segoe UI',
  Roboto, 'Helvetica Neue', sans-serif;
```

Body text defaults to **13px (`bodyMd`)**, not 16px. Use `font-variant-numeric: tabular-nums` for all data/number displays. Weights: regular 400 body, medium 500 emphasis, semibold 600 buttons and smaller headings, bold 700 headings 2xl+.

| Variant | Size | Weight | Line height | Letter spacing |
|---------|------|--------|-------------|----------------|
| headingXs | 13px | 600 | 20px | normal |
| headingSm / headingMd | 14px | 600 | 20px | normal |
| headingLg | 16px | 600 | 24px | normal |
| headingXl | 20px | 600 | 24px | normal |
| heading2xl | 24px | 700 | 28px | dense (-0.2px) |
| heading3xl | 28px | 700 | 32px | denser (-0.3px) |
| bodyXs | 11px | 400 | 16px | normal |
| bodySm | 12px | 400 | 16px | normal |
| bodyMd | 13px | 400 | 20px | normal |
| bodyLg | 14px | 400 | 20px | normal |

Full font-size (11–40px), line-height, and letter-spacing token tables: detail file `polaris-tokens.md`.

## Color

Semantic tokens (`--p-color-*` CSS custom properties) adapt automatically between light and dark. Core values:

| Role | Light | Dark |
|------|-------|------|
| Page bg `--p-color-bg` | `#FFFFFF` | `#1A1A1A` |
| Surface (cards/panels) `--p-color-bg-surface` | `#FFFFFF` | `#303030` |
| Surface hover / active / selected | `#F7F7F7` / `#F1F1F1` / `#F2F2F2` | `#3A3A3A` / `#444444` / `#404040` |
| Surface secondary / tertiary | `#F7F7F7` / `#F3F3F3` | `#1A1A1A` / `#2A2A2A` |
| Text `--p-color-text` | `#303030` | `#E3E3E3` |
| Text secondary / disabled | `#6D7175` / `#8C9196` | `#A1A1A1` / `#6D6D6D` |
| Brand fill (primary buttons) | `#008060` | `#008060` |
| Brand hover / active | `#006E52` / `#005C43` | `#33997A` / `#4DAF8F` |
| Brand text/icon | `#008060` | `#5BBF9A` |
| Interactive / link | `#005BD3` (hover `#003D8F`) | `#6DA5E8` (hover `#8DBDFF`) |
| Success | `#008060` | `#5BBF9A` |
| Warning | fill `#B98900`, text `#916A00` | `#D4A72C` |
| Critical/destructive | `#D72C0D` | text `#E87A63`, fill `#E05A3E` |
| Info | `#2C6ECB` | text `#6DA5E8`, fill `#4B8ADB` |
| Border default / secondary / tertiary | `#C9CCCF` / `#E1E3E5` / `#F3F3F3` | `#505050` / `#404040` / `#303030` |
| Border hover / focus | `#999EA4` / `#005BD3` | `#6D6D6D` / `#6DA5E8` |
| Icon default / secondary / disabled | `#4A4A4A` / `#8C9196` / `#BABEC3` | `#B5B5B5` / `#7D7D7D` / `#5C5C5C` |
| Solid fill `--p-color-bg-fill` | `#303030` | `#E3E3E3` |
| Disabled fill | `#EBEBEB` | `#3A3A3A` |

Shopify green is the primary brand and success color; blue `#005BD3` is interactive/link only — keep them separate. Banner surfaces: info `#EBF5FA`, success `#F1F8F5`, warning `#FFF8E6`, critical `#FFF4F4` (dark: `#1A2E3B`, `#1A2E22`, `#3B2E1A`, `#3B1A1A`). Text on brand/info/success/critical fills is white in both modes; on warning fill white in light, `#1A1200` in dark. Grays are warm/neutral, not cool/blue. Every remaining bg/text/icon/border token (brand surface variants, transparent fills, on-fill states, semantic borders): `polaris-tokens.md`.

## Spacing, Radius, Borders, Shadows, Motion, Z-Index

Spacing is a 4px base scale: `--p-space-100` 4px, `-200` 8px, `-300` 12px, `-400` 16px, `-500` 20px, `-600` 24px, `-800` 32px, `-1000` 40px, `-1200` 48px, `-1600` 64px, up to `-3200` 128px (plus 1px/2px/6px steps). Component internal padding typically 8–16px; card padding 16 or 20px; section spacing 16–32px; page padding 16–24px; inline gap 8px; card grid gap 16px.

Radius is larger/softer than most enterprise systems: **8px** (`--p-border-radius-200`) on buttons, inputs, nav items, toasts; **12px** (`-300`) on cards, banners, popovers, modals, tables; 4px small elements — checkboxes, thumbnails, skeleton bars (`-100`), 6px medium elements and extra-large thumbnails (`-150`), 16/20/30px larger/pill, `9999px` full pill/circle (badges, avatars, radios).

Border widths: `0.66px` (`--p-border-width-0165`, inputs and secondary buttons — thinner than the usual 1px), 1px default, 2px focus/checkbox, 4px banner accent. Default surface/input border: `1px solid var(--p-color-border)`; divider: `1px solid var(--p-color-border-secondary)`; focus border `2px solid var(--p-color-border-focus)`.

Shadows are directional (Y-offset, light from above), not uniform spread: `--p-shadow-100` `0 1px 0 rgba(0,0,0,.05)` minimal; `-200` `0 1px 2px rgba(0,0,0,.15)` cards; `-300` popovers/elevated cards; `-400` dropdowns/menus; `-500` modals; `-600` maximum/toasts. Dark mode uses much stronger opacity (0.25–0.50). Inset shadows for pressed/recessed states. Focus ring everywhere: `box-shadow: 0 0 0 2px var(--p-color-border-focus); outline: 1px solid transparent;`

Motion: default transition `background-color, border-color, box-shadow, color` at **150ms** with `--p-motion-ease` `cubic-bezier(0.25, 0.1, 0.25, 1)`. 50ms micro, 100ms hover/active feedback, 200ms standard, 300ms popovers/dropdowns, 350ms modal entry, 400ms page, 500ms slow, 5000ms skeleton. Ease-in for entering, ease-out for exiting, linear for progress/loading; keyframes for bounce, fade-in, pulse, spin, appear-above/below.

Z-index: sticky/fixed 100, popovers/tooltips 400, nav overlays 510, skip link 512, toasts 513, backdrop 514, modals 515, sheets 516, popovers-in-modals 517, nav sidebar 518, top bar 519, global loading bar 520. Full shadow/motion/z token values: `polaris-tokens.md`.

## Components

Full CSS for every component below, plus resource list/index table and thumbnail/avatar sizes: `polaris-components.md`.

**Buttons.** Primary: brand fill `#008060` (hover `#006E52`, active `#005C43`), white text, 8px radius, min-height 36px, padding 6px 16px, 13px/600/20px, no border, 150ms background transition. Secondary: fill `#F7F7F7` (hover `#F1F1F1`), text `#303030`, 0.66px border `#C9CCCF`, 8px radius. Tertiary/plain: transparent, link blue, underlined, padding 2px 6px. Destructive: critical fill, white text. Disabled (all): fill `#EBEBEB`, text `#8C9196`, `pointer-events: none`. Sizes: micro 20px min-height/12px, slim 28px/12px, medium 36px/13px (default), large 44px/15px. Full-width variant is `width: 100%`.

**Cards.** Surface bg, 12px radius, `--p-shadow-200`, `overflow: hidden`; or border variant with 1px secondary border and no shadow. Header/section/footer padding 16px, sections separated by 1px secondary-border top; subdued section bg `#F7F7F7`.

**Data tables.** Surface bg, 12px radius. Header bg `#F7F7F7`, 1px secondary bottom border; header cells 8px 16px, 12px/600, secondary text, left-aligned. Cells 12px 16px, 13px, middle-aligned; row bottom border secondary; hover `#F7F7F7`, selected `#F2F2F2`. Numeric columns right-aligned with tabular-nums; totals row 600 on secondary bg; sortable headers are pointers with sort icon on hover. Index-table header is sticky (top 0, z 100). Resource-list items: 12px 16px, flex, 12px gap, pointer, same hover/selected.

**Navigation.** Sidebar 240px, surface bg, 1px secondary right border, 8px vertical padding. Items: flex, 8px gap, 4px 12px padding, 32px min-height, 13px, 8px radius, 8px side margins; hover `#F7F7F7`; active/selected `#F2F2F2` at 600. Icons 20px in icon color. Section titles 12px/600 secondary, uppercase, 0.05em spacing; sub-items indent 32px.

**Top bar.** 56px, dark `#1A1A1A` in both modes, white text, 16px side padding, z 519. Search inside: `rgba(255,255,255,.12)` bg, 8px radius, 36px height, max-width 580px. Icons `rgba(255,255,255,.8)`, white on hover.

**Inputs.** Surface bg, 0.66px border `#C9CCCF`, 8px radius, padding 6px 12px, min-height 36px, 13px/20px. Hover border `#999EA4`; focus border `#005BD3` plus `0 0 0 1px` same-color shadow; error border/shadow critical `#D72C0D`. Placeholder secondary text. Label 13px regular above input, 4px margin; help text 12px secondary below. Disabled: tertiary bg `#F3F3F3`, disabled text/border, `cursor: not-allowed`. Select is the same box with `appearance: none`, extra right padding, chevron at right.

**Banners.** Tinted surface bg per tone (see Color), 12px radius, padding 12px 16px, 4px left border in the tone's border color. Title 13px/600, body 13px.

**Badges.** Pill (9999px), padding 2px 8px, 12px/16px, inline-flex. Default `#F7F7F7`/`#303030`; info `#E3F0FF`/`#1F5199`; success `#AEE9D1`/`#0D5334`; warning and attention `#FFD79D`/`#5E4200`; critical `#FED3D1`/`#6E1612`; new = brand fill, white text.

**Modals.** Backdrop `rgba(0,0,0,.5)`, fixed inset 0, z 514. Container surface bg, 12px radius, `--p-shadow-600`, max-width 620px, width `calc(100% - 32px)`, max-height `calc(100vh - 64px)`, z 515. Header padding 16px 20px with secondary bottom border; title 16px/600/24px; body padding 20px, scrolls; footer 16px 20px, top border, right-aligned actions, 8px gap.

**Toast.** Fill `#303030`, inverse text, 8px radius, padding 12px 16px, `--p-shadow-600`, 13px, min-height 44px, z 513. **Popover:** surface, 12px radius, `--p-shadow-400`, 1px secondary border, z 400, width 200–400px.

**Tabs.** Container bottom border secondary. Items padding 8px 16px, 13px, secondary text; hover primary text on surface-hover; active primary text with 3px brand-green bottom border (`margin-bottom: -1px`). Fitted tabs flex equally, centered.

**Checkbox/radio.** 18px, 2px border; checkbox 4px radius, checked = brand fill/border; radio circular, selected brand border with 8px brand dot. **Pagination:** 36px min square buttons, 8px radius, 0.66px border, centered content.

**Loading.** Skeleton bars on tertiary fill `#F3F3F3`, 4px radius, pulse 1.5s (opacity 1→0.4); body bar 8px tall, display 28px, thumbnail 40px square. Spinner brand green, 20px small / 44px large, spin 500ms linear.

**Thumbnails/avatars.** Thumbnails 24/40/60px at 4px radius, 80px at 6px; avatar circular; initials fallback on secondary fill, secondary text, 600, centered.

## Layout

Standard admin frame: 56px dark top bar full width, 240px side nav (hidden on mobile), scrollable padded content. Breakpoints: xs 0, sm 490px, md 768px, lg 1040px (nav appears), xl 1440px. Page: standard max-width 998px centered, narrow 752px, full-width 100%; padding 16px mobile / 24px desktop; header margin-bottom 16px; page title 20px/600/24px. Stack content with 16px gaps; section spacing 24–32px.

## Interaction States

Default base; hover shifts to surface-hover or fill-hover; active/pressed to the darker active variant; focus gets the 2px focus ring; disabled is muted with `cursor: not-allowed` and reduced contrast; selected uses surface-selected, optionally with a check icon. Transitions per Motion above.

## Dark Mode

Apply via `<html class="p-color-scheme--dark">` or `color-scheme: dark`; semantic tokens swap (page `#1A1A1A`, surface `#303030`, text `#E3E3E3`, brand fill stays `#008060` while brand text/icon lightens to `#5BBF9A`, links `#6DA5E8`, borders `#505050`/`#404040`, shadows stronger, top bar stays `#1A1A1A`). Full swap table: `polaris-dark-data-tailwind.md`.

## Data Visualization

Categorical series in order: `#2C6ECB` blue, `#008060` green, `#B98900` yellow, `#D72C0D` red, `#9C6ADE` purple, `#00A0AC` teal, `#E06A16` orange, `#B44E8B` pink, `#8C9196` gray, `#3E4345` dark gray. Sequential blue `#EBF5FA → #A4C8E1 → #2C6ECB → #1F5199 → #002E5D`; green `#F1F8F5 → #95C9B4 → #008060 → #005C43 → #002E22`. Positive green, negative red, warning amber, neutral `#8C9196` (dark variants as in Color). Charts: transparent bg, horizontal gridlines only in secondary border, axis labels 12px secondary, data labels 12px semibold, titles 13px semibold, tabular-nums, bar radius 4px top corners only.

## Tailwind Mapping & Icons

Nearest Tailwind: surface `bg-white`, secondary `bg-gray-50`, border `border-gray-300`, text `text-gray-800`, secondary text `text-gray-500`, brand `emerald-700`, interactive `blue-700`, critical `red-600`, warning `amber-600`, 8px radius `rounded-lg`, 12px `rounded-xl`, shadow-200/400/600 ≈ `shadow-sm/md/xl`, space-400 = `p-4`/`gap-4`. Critical differences: body 13px has no Tailwind match (use `text-[13px]`); radius 8/12px vs Tailwind's 4px `rounded`; softer directional shadows; warm grays; primary green not blue, with blue reserved for links; 0.66px borders.

Icons come from `@shopify/polaris-icons`: 16px inline/badges, 20px default/nav/buttons, 24px standalone/empty states; colors follow the icon tokens (default `#4A4A4A`, secondary, interactive, brand, critical, warning, success).

## Quick Checklist

System font stack; body 13px; brand `#008060`, links `#005BD3`; radius 8px controls / 12px cards; directional shadows; warm grays; buttons 36px/600; top bar 56px dark; tables subtle `#F7F7F7` header, thin borders; inputs 8px/36px/0.66px border, 13px labels above; banners 12px radius, 4px left border, tinted bg; focus ring `0 0 0 2px #005BD3`; transitions 150ms ease; disabled muted + `not-allowed`; tabular-nums on numbers; cards 12px radius, subtle shadow or border.

## Detail Files

- `~/workspace/custom-skills/design-elevation/references/polaris-tokens.md` — every token table: font sizes/weights/line-heights/letter-spacing, all bg/text/icon/border colors light+dark, spacing, radius, border widths, shadows light/dark/inset, z-index, motion durations/easings/keyframes. Open with `muse.read` when an exact token value is not in this file.
- `~/workspace/custom-skills/design-elevation/references/polaris-components.md` — full CSS patterns for buttons, cards, tables, nav, top bar, inputs, banners, badges, modals, toast, popover, tabs, checkbox/radio, select, skeleton, spinner, pagination, resource list/index table, thumbnails/avatars, plus layout frame, shell dimensions, breakpoints, and page CSS. Open with `muse.read` when building a specific component or the admin frame.
- `~/workspace/custom-skills/design-elevation/references/polaris-dark-data-tailwind.md` — dark-mode implementation and full token-swap table, data-visualization palettes and chart rules, the full Polaris-to-Tailwind mapping, and the icon system. Open with `muse.read` for dark mode, charts, Tailwind translation, or icons.
