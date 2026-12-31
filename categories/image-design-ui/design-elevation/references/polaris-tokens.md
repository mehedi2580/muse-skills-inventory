# Shopify Polaris — Full Token Tables

Lookup tables for `polaris-design-system.md`. Open when you need an exact token value beyond the core set in the main reference. Values are light/dark where both exist; semantic tokens adapt automatically between modes.

## Typography

### Font Family
```css
font-family: -apple-system, BlinkMacSystemFont, 'San Francisco', 'Segoe UI',
  Roboto, 'Helvetica Neue', sans-serif;
```

Polaris uses the system font stack -- no custom web font. This ensures fast loading and native feel across platforms.

### Font Size Tokens
| Token | Value | Rem |
|-------|-------|-----|
| `--p-font-size-275` | 11px | 0.6875rem |
| `--p-font-size-300` | 12px | 0.75rem |
| `--p-font-size-325` | 13px | 0.8125rem |
| `--p-font-size-350` | 14px | 0.875rem |
| `--p-font-size-400` | 16px | 1rem |
| `--p-font-size-450` | 18px | 1.125rem |
| `--p-font-size-500` | 20px | 1.25rem |
| `--p-font-size-550` | 22px | 1.375rem |
| `--p-font-size-600` | 24px | 1.5rem |
| `--p-font-size-700` | 28px | 1.75rem |
| `--p-font-size-750` | 30px | 1.875rem |
| `--p-font-size-800` | 32px | 2rem |
| `--p-font-size-900` | 36px | 2.25rem |
| `--p-font-size-1000` | 40px | 2.5rem |

### Font Weight Tokens
| Token | Value | Usage |
|-------|-------|-------|
| `--p-font-weight-regular` | 400 | Body text, descriptions |
| `--p-font-weight-medium` | 500 | Emphasis, subheadings |
| `--p-font-weight-semibold` | 600 | Buttons, smaller headings |
| `--p-font-weight-bold` | 700 | Headings, strong emphasis |

### Line Height Tokens
| Token | Value |
|-------|-------|
| `--p-font-line-height-300` | 16px (1rem) |
| `--p-font-line-height-400` | 20px (1.25rem) |
| `--p-font-line-height-500` | 24px (1.5rem) |
| `--p-font-line-height-600` | 28px (1.75rem) |
| `--p-font-line-height-700` | 32px (2rem) |
| `--p-font-line-height-800` | 36px (2.25rem) |
| `--p-font-line-height-1000` | 44px (2.75rem) |
| `--p-font-line-height-1200` | 52px (3.25rem) |

### Letter Spacing Tokens
| Token | Value |
|-------|-------|
| `--p-font-letter-spacing-densest` | -0.54px |
| `--p-font-letter-spacing-denser` | -0.3px |
| `--p-font-letter-spacing-dense` | -0.2px |
| `--p-font-letter-spacing-normal` | 0 |

### Type Scale (Semantic Variants)
| Variant | Size | Weight | Line Height | Letter Spacing |
|---------|------|--------|-------------|----------------|
| headingXs | 13px | 600 | 20px | normal |
| headingSm | 14px | 600 | 20px | normal |
| headingMd | 14px | 600 | 20px | normal |
| headingLg | 16px | 600 | 24px | normal |
| headingXl | 20px | 600 | 24px | normal |
| heading2xl | 24px | 700 | 28px | dense |
| heading3xl | 28px | 700 | 32px | denser |
| bodyXs | 11px | 400 | 16px | normal |
| bodySm | 12px | 400 | 16px | normal |
| bodyMd | 13px | 400 | 20px | normal |
| bodyLg | 14px | 400 | 20px | normal |

### Key Rules
- Body text defaults to 13px (`bodyMd`), NOT 16px
- System font stack only -- no Google Fonts needed
- Use `font-variant-numeric: tabular-nums` for all data/number displays
- Headings use semibold (600) for smaller sizes, bold (700) for 2xl+

---

## Color System

Polaris uses semantic color tokens that automatically adapt between light and dark modes. All colors are referenced via CSS custom properties.

### Background Colors
| Token | Light Mode | Dark Mode | Usage |
|-------|-----------|-----------|-------|
| `--p-color-bg` | `#FFFFFF` | `#1A1A1A` | Default page background |
| `--p-color-bg-surface` | `#FFFFFF` | `#303030` | Cards, panels, elevated surfaces |
| `--p-color-bg-surface-hover` | `#F7F7F7` | `#3A3A3A` | Surface hover state |
| `--p-color-bg-surface-active` | `#F1F1F1` | `#444444` | Surface pressed state |
| `--p-color-bg-surface-selected` | `#F2F2F2` | `#404040` | Selected surface state |
| `--p-color-bg-surface-secondary` | `#F7F7F7` | `#1A1A1A` | Secondary surfaces |
| `--p-color-bg-surface-tertiary` | `#F3F3F3` | `#2A2A2A` | Tertiary surfaces |
| `--p-color-bg-surface-brand` | `#008060` | `#008060` | Brand-colored surfaces |
| `--p-color-bg-surface-brand-hover` | `#006E52` | `#33997A` | Brand surface hover |
| `--p-color-bg-surface-brand-active` | `#005C43` | `#4DAF8F` | Brand surface active |
| `--p-color-bg-surface-brand-selected` | `#005C43` | `#4DAF8F` | Brand surface selected |
| `--p-color-bg-surface-info` | `#EBF5FA` | `#1A2E3B` | Info banner background |
| `--p-color-bg-surface-success` | `#F1F8F5` | `#1A2E22` | Success banner background |
| `--p-color-bg-surface-warning` | `#FFF8E6` | `#3B2E1A` | Warning banner background |
| `--p-color-bg-surface-critical` | `#FFF4F4` | `#3B1A1A` | Critical/error background |
| `--p-color-bg-fill` | `#303030` | `#E3E3E3` | Solid fill backgrounds |
| `--p-color-bg-fill-hover` | `#3A3A3A` | `#D9D9D9` | Solid fill hover |
| `--p-color-bg-fill-active` | `#444444` | `#CCCCCC` | Solid fill active |
| `--p-color-bg-fill-brand` | `#008060` | `#008060` | Primary brand fill (buttons) |
| `--p-color-bg-fill-brand-hover` | `#006E52` | `#33997A` | Brand fill hover |
| `--p-color-bg-fill-brand-active` | `#005C43` | `#4DAF8F` | Brand fill pressed |
| `--p-color-bg-fill-brand-selected` | `#005C43` | `#4DAF8F` | Brand fill selected |
| `--p-color-bg-fill-brand-disabled` | `#99C4B4` | `#334D43` | Brand fill disabled |
| `--p-color-bg-fill-info` | `#2C6ECB` | `#4B8ADB` | Info fill |
| `--p-color-bg-fill-success` | `#008060` | `#33997A` | Success fill |
| `--p-color-bg-fill-warning` | `#B98900` | `#D4A72C` | Warning fill |
| `--p-color-bg-fill-critical` | `#D72C0D` | `#E05A3E` | Critical/destructive fill |
| `--p-color-bg-fill-disabled` | `#EBEBEB` | `#3A3A3A` | Disabled fill |
| `--p-color-bg-fill-secondary` | `#F7F7F7` | `#303030` | Secondary fill bg |
| `--p-color-bg-fill-secondary-hover` | `#F1F1F1` | `#3A3A3A` | Secondary fill hover |
| `--p-color-bg-fill-secondary-active` | `#EBEBEB` | `#444444` | Secondary fill active |
| `--p-color-bg-fill-tertiary` | `#F3F3F3` | `#2A2A2A` | Tertiary fill bg |
| `--p-color-bg-fill-transparent` | `transparent` | `transparent` | Transparent fill |
| `--p-color-bg-fill-transparent-hover` | `rgba(0,0,0,0.05)` | `rgba(255,255,255,0.08)` | Transparent fill hover |
| `--p-color-bg-fill-transparent-active` | `rgba(0,0,0,0.08)` | `rgba(255,255,255,0.12)` | Transparent fill active |
| `--p-color-bg-fill-transparent-selected` | `rgba(0,0,0,0.06)` | `rgba(255,255,255,0.10)` | Transparent fill selected |

### Text Colors
| Token | Light Mode | Dark Mode | Usage |
|-------|-----------|-----------|-------|
| `--p-color-text` | `#303030` | `#E3E3E3` | Primary text |
| `--p-color-text-secondary` | `#6D7175` | `#A1A1A1` | Secondary/subdued text |
| `--p-color-text-disabled` | `#8C9196` | `#6D6D6D` | Disabled text |
| `--p-color-text-brand` | `#008060` | `#5BBF9A` | Brand-colored text |
| `--p-color-text-brand-hover` | `#006E52` | `#7BCFAF` | Brand text hover |
| `--p-color-text-brand-on-bg-fill` | `#FFFFFF` | `#FFFFFF` | Text on brand fill |
| `--p-color-text-brand-on-bg-fill-hover` | `#FFFFFF` | `#FFFFFF` | Text on brand fill hover |
| `--p-color-text-brand-on-bg-fill-active` | `#FFFFFF` | `#FFFFFF` | Text on brand fill active |
| `--p-color-text-brand-on-bg-fill-disabled` | `#FFFFFF` | `#FFFFFF` | Text on brand fill disabled |
| `--p-color-text-info` | `#2C6ECB` | `#6DA5E8` | Info text |
| `--p-color-text-info-on-bg-fill` | `#FFFFFF` | `#FFFFFF` | Text on info fill |
| `--p-color-text-success` | `#008060` | `#5BBF9A` | Success text |
| `--p-color-text-success-on-bg-fill` | `#FFFFFF` | `#FFFFFF` | Text on success fill |
| `--p-color-text-warning` | `#916A00` | `#D4A72C` | Warning text |
| `--p-color-text-warning-on-bg-fill` | `#FFFFFF` | `#1A1200` | Text on warning fill |
| `--p-color-text-critical` | `#D72C0D` | `#E87A63` | Critical/error text |
| `--p-color-text-critical-on-bg-fill` | `#FFFFFF` | `#FFFFFF` | Text on critical fill |
| `--p-color-text-inverse` | `#FFFFFF` | `#1A1A1A` | Inverse text (on dark/light) |
| `--p-color-text-link` | `#005BD3` | `#6DA5E8` | Links (interactive text) |
| `--p-color-text-link-hover` | `#003D8F` | `#8DBDFF` | Link hover |

### Icon Colors
| Token | Light Mode | Dark Mode | Usage |
|-------|-----------|-----------|-------|
| `--p-color-icon` | `#4A4A4A` | `#B5B5B5` | Default icon color |
| `--p-color-icon-secondary` | `#8C9196` | `#7D7D7D` | Secondary icon color |
| `--p-color-icon-disabled` | `#BABEC3` | `#5C5C5C` | Disabled icon color |
| `--p-color-icon-brand` | `#008060` | `#5BBF9A` | Brand icon color |
| `--p-color-icon-info` | `#2C6ECB` | `#6DA5E8` | Info icon color |
| `--p-color-icon-success` | `#008060` | `#5BBF9A` | Success icon color |
| `--p-color-icon-warning` | `#B98900` | `#D4A72C` | Warning icon color |
| `--p-color-icon-critical` | `#D72C0D` | `#E87A63` | Critical icon color |
| `--p-color-icon-interactive` | `#005BD3` | `#6DA5E8` | Interactive/link icon |

### Border Colors
| Token | Light Mode | Dark Mode | Usage |
|-------|-----------|-----------|-------|
| `--p-color-border` | `#C9CCCF` | `#505050` | Default border |
| `--p-color-border-hover` | `#999EA4` | `#6D6D6D` | Border hover |
| `--p-color-border-disabled` | `#EBEBEB` | `#3A3A3A` | Disabled border |
| `--p-color-border-secondary` | `#E1E3E5` | `#404040` | Subtle/secondary border |
| `--p-color-border-tertiary` | `#F3F3F3` | `#303030` | Very subtle border |
| `--p-color-border-focus` | `#005BD3` | `#6DA5E8` | Focus ring border |
| `--p-color-border-brand` | `#008060` | `#5BBF9A` | Brand border |
| `--p-color-border-info` | `#A4C8E1` | `#2C5282` | Info border |
| `--p-color-border-success` | `#95C9B4` | `#1A5C3A` | Success border |
| `--p-color-border-warning` | `#E1B878` | `#664D00` | Warning border |
| `--p-color-border-critical` | `#E0A5A0` | `#6B1D0D` | Critical border |
| `--p-color-border-critical-secondary` | `#D72C0D` | `#E87A63` | Strong critical border |
| `--p-color-border-interactive` | `#005BD3` | `#6DA5E8` | Interactive element border |
| `--p-color-border-interactive-hover` | `#003D8F` | `#8DBDFF` | Interactive hover border |
| `--p-color-border-interactive-focus` | `#005BD3` | `#6DA5E8` | Interactive focus border |
| `--p-color-border-interactive-active` | `#003D8F` | `#8DBDFF` | Interactive active border |
| `--p-color-border-interactive-disabled` | `#BABEC3` | `#5C5C5C` | Interactive disabled border |

### Brand / Shopify Green
| Name | Hex | Usage |
|------|-----|-------|
| Shopify Green (primary) | `#008060` | Primary brand, primary buttons, success |
| Shopify Green Dark | `#006E52` | Hover states |
| Shopify Green Darker | `#005C43` | Active/pressed states |
| Shopify Green Light | `#5BBF9A` | Dark mode primary text/icons |

### Semantic Color Summary
| Role | Light Mode | Dark Mode |
|------|-----------|-----------|
| Primary/Brand | `#008060` (green) | `#008060` |
| Interactive | `#005BD3` (blue) | `#6DA5E8` |
| Success | `#008060` | `#5BBF9A` |
| Warning | `#B98900` | `#D4A72C` |
| Critical/Destructive | `#D72C0D` | `#E87A63` |
| Info | `#2C6ECB` | `#6DA5E8` |

---

## Spacing

### Spacing Scale
Polaris uses a 4px base unit spacing scale:

| Token | Value |
|-------|-------|
| `--p-space-0` | 0 |
| `--p-space-025` | 1px (0.0625rem) |
| `--p-space-050` | 2px (0.125rem) |
| `--p-space-100` | 4px (0.25rem) |
| `--p-space-150` | 6px (0.375rem) |
| `--p-space-200` | 8px (0.5rem) |
| `--p-space-300` | 12px (0.75rem) |
| `--p-space-400` | 16px (1rem) |
| `--p-space-500` | 20px (1.25rem) |
| `--p-space-600` | 24px (1.5rem) |
| `--p-space-800` | 32px (2rem) |
| `--p-space-1000` | 40px (2.5rem) |
| `--p-space-1200` | 48px (3rem) |
| `--p-space-1600` | 64px (4rem) |
| `--p-space-2000` | 80px (5rem) |
| `--p-space-2400` | 96px (6rem) |
| `--p-space-2800` | 112px (7rem) |
| `--p-space-3200` | 128px (8rem) |

### Key Spacing Rules
- 4px base unit, consistent throughout
- Component internal padding typically uses `--p-space-200` (8px) to `--p-space-400` (16px)
- Card padding: `--p-space-400` (16px) or `--p-space-500` (20px)
- Section spacing: `--p-space-400` to `--p-space-800`
- Page-level padding: `--p-space-400` to `--p-space-600`

---

## Borders & Radius

### Border Radius Tokens
| Token | Value | Usage |
|-------|-------|-------|
| `--p-border-radius-0` | 0 | No rounding |
| `--p-border-radius-050` | 2px (0.125rem) | Small elements |
| `--p-border-radius-100` | 4px (0.25rem) | Checkboxes, thumbnails, skeleton bars |
| `--p-border-radius-150` | 6px (0.375rem) | Medium elements |
| `--p-border-radius-200` | 8px (0.5rem) | Buttons, inputs, nav items, toasts |
| `--p-border-radius-300` | 12px (0.75rem) | Cards, banners, popovers, modals, tables |
| `--p-border-radius-400` | 16px (1rem) | Extra-large containers |
| `--p-border-radius-500` | 20px (1.25rem) | Pill shapes |
| `--p-border-radius-750` | 30px (1.875rem) | Full pill |
| `--p-border-radius-full` | 9999px | Circle/pill |

**Important:** Polaris uses larger radii than many enterprise systems. Buttons and inputs use `8px` (`--p-border-radius-200`); cards use `12px` (`--p-border-radius-300`, see component patterns). This gives the softer, more approachable Shopify feel.

### Border Width Tokens
| Token | Value |
|-------|-------|
| `--p-border-width-0` | 0 |
| `--p-border-width-0165` | 0.66px |
| `--p-border-width-025` | 1px |
| `--p-border-width-050` | 2px |
| `--p-border-width-100` | 4px |

### Common Borders
```css
/* Default card/surface border */
border: var(--p-border-width-025) solid var(--p-color-border);
/* 1px solid #C9CCCF (light) or #505050 (dark) */

/* Input border */
border: var(--p-border-width-0165) solid var(--p-color-border); /* 0.66px */

/* Focus border */
border: var(--p-border-width-050) solid var(--p-color-border-focus);
/* 2px solid #005BD3 */

/* Divider */
border-top: var(--p-border-width-025) solid var(--p-color-border-secondary);
```

---

## Shadows

### Shadow Tokens
| Token | Value | Usage |
|-------|-------|-------|
| `--p-shadow-0` | `none` | No shadow |
| `--p-shadow-100` | `0 1px 0 0 rgba(0,0,0,0.05)` | Minimal elevation, divider shadow |
| `--p-shadow-200` | `0 1px 2px 0 rgba(0,0,0,0.15)` | Cards, low elevation |
| `--p-shadow-300` | `0 2px 4px 0 rgba(26,26,26,0.1), 0 1px 6px 0 rgba(26,26,26,0.05)` | Elevated cards, popovers |
| `--p-shadow-400` | `0 4px 12px 0 rgba(26,26,26,0.12), 0 2px 6px 0 rgba(26,26,26,0.04)` | Dropdowns, action menus |
| `--p-shadow-500` | `0 8px 20px 0 rgba(26,26,26,0.12), 0 3px 8px 0 rgba(26,26,26,0.06)` | Modals, dialogs |
| `--p-shadow-600` | `0 12px 32px -4px rgba(26,26,26,0.16), 0 4px 12px 0 rgba(26,26,26,0.08)` | Maximum elevation, toasts |

### Shadow (Dark Mode)
In dark mode, shadows use stronger opacity values since dark surfaces need more pronounced shadows:

| Token | Dark Mode Value |
|-------|----------------|
| `--p-shadow-200` | `0 1px 2px 0 rgba(0,0,0,0.40)` |
| `--p-shadow-300` | `0 2px 4px 0 rgba(0,0,0,0.30), 0 1px 6px 0 rgba(0,0,0,0.15)` |
| `--p-shadow-400` | `0 4px 12px 0 rgba(0,0,0,0.35), 0 2px 6px 0 rgba(0,0,0,0.15)` |
| `--p-shadow-500` | `0 8px 20px 0 rgba(0,0,0,0.40), 0 3px 8px 0 rgba(0,0,0,0.20)` |
| `--p-shadow-600` | `0 12px 32px -4px rgba(0,0,0,0.50), 0 4px 12px 0 rgba(0,0,0,0.25)` |

### Inset Shadows
| Token | Value | Usage |
|-------|-------|-------|
| `--p-shadow-inset-100` | `inset 0 1px 1px 0 rgba(0,0,0,0.08)` | Pressed state, recessed inputs |
| `--p-shadow-inset-200` | `inset 0 2px 1px 0 rgba(0,0,0,0.15)` | Deeply pressed state |

### Focus Ring
```css
/* Focus ring (token resolves to #005BD3 light, #6DA5E8 dark) */
box-shadow: 0 0 0 2px var(--p-color-border-focus);
outline: 1px solid transparent;
```

**Note:** Polaris uses directional shadows (Y-offset), unlike systems that use uniform spread. This gives a natural light-from-above effect.

---

## Z-Index Scale

| Token | Value | Usage |
|-------|-------|-------|
| `--p-z-index-1` | 100 | Sticky headers, fixed elements |
| `--p-z-index-2` | 400 | Popovers, tooltips |
| `--p-z-index-3` | 510 | Navigation overlays |
| `--p-z-index-4` | 512 | Skip-to-content link |
| `--p-z-index-5` | 513 | Toast notifications |
| `--p-z-index-6` | 514 | Backdrop/overlay |
| `--p-z-index-7` | 515 | Modal dialogs |
| `--p-z-index-8` | 516 | Sheet panels |
| `--p-z-index-9` | 517 | Top-level popovers in modals |
| `--p-z-index-10` | 518 | Navigation sidebar |
| `--p-z-index-11` | 519 | Top bar |
| `--p-z-index-12` | 520 | Global loading bar |

---

## Motion / Animation

### Duration Tokens
| Token | Value | Usage |
|-------|-------|-------|
| `--p-motion-duration-0` | 0ms | Instant |
| `--p-motion-duration-50` | 50ms | Micro interactions |
| `--p-motion-duration-100` | 100ms | Quick feedback (hover, active) |
| `--p-motion-duration-150` | 150ms | Color transitions, fades |
| `--p-motion-duration-200` | 200ms | Standard transitions |
| `--p-motion-duration-250` | 250ms | Moderate transitions |
| `--p-motion-duration-300` | 300ms | Popovers, dropdowns |
| `--p-motion-duration-350` | 350ms | Modal entry |
| `--p-motion-duration-400` | 400ms | Page transitions |
| `--p-motion-duration-450` | 450ms | Complex animations |
| `--p-motion-duration-500` | 500ms | Slow transitions |
| `--p-motion-duration-5000` | 5000ms | Loading skeleton |

### Easing Tokens
| Token | Value | Usage |
|-------|-------|-------|
| `--p-motion-ease` | `cubic-bezier(0.25, 0.1, 0.25, 1)` | General purpose ease |
| `--p-motion-ease-in` | `cubic-bezier(0.42, 0, 1, 1)` | Entering elements |
| `--p-motion-ease-out` | `cubic-bezier(0, 0, 0.58, 1)` | Exiting elements |
| `--p-motion-ease-in-out` | `cubic-bezier(0.42, 0, 0.58, 1)` | Symmetric transitions |
| `--p-motion-linear` | `linear` | Progress bars, loading |

### Motion Keyframes
| Token | Usage |
|-------|-------|
| `--p-motion-keyframes-bounce` | Bounce effect for emphasis |
| `--p-motion-keyframes-fade-in` | Fade in entry |
| `--p-motion-keyframes-pulse` | Pulsing skeleton/loading |
| `--p-motion-keyframes-spin` | Spinner rotation |
| `--p-motion-keyframes-appear-above` | Slide up from below |
| `--p-motion-keyframes-appear-below` | Slide down from above |
