# Shopify Polaris — Dark Mode, Data Visualization, Tailwind Mapping & Icons

Detail for `polaris-design-system.md`. Open for the full dark-mode swap table, chart palettes, Tailwind equivalents, or icon sizes/colors.

## Dark Mode

### Implementation
```html
<!-- Apply dark mode via class on html or body -->
<html class="p-color-scheme--dark">

<!-- Or via CSS custom property -->
<html style="color-scheme: dark;">
```

### Key Token Swaps
| Property | Light | Dark |
|----------|-------|------|
| Page bg | `#FFFFFF` | `#1A1A1A` |
| Surface bg | `#FFFFFF` | `#303030` |
| Primary text | `#303030` | `#E3E3E3` |
| Secondary text | `#6D7175` | `#A1A1A1` |
| Disabled text | `#8C9196` | `#6D6D6D` |
| Primary/brand | `#008060` | `#008060` |
| Brand text/icon | `#008060` | `#5BBF9A` |
| Interactive/link | `#005BD3` | `#6DA5E8` |
| Critical text | `#D72C0D` | `#E87A63` |
| Warning fill | `#B98900` | `#D4A72C` |
| Border default | `#C9CCCF` | `#505050` |
| Border secondary | `#E1E3E5` | `#404040` |
| Surface hover | `#F7F7F7` | `#3A3A3A` |
| Surface selected | `#F2F2F2` | `#404040` |
| Fill (buttons) | `#303030` | `#E3E3E3` |
| Shadow base | `rgba(0,0,0,0.05-0.16)` | `rgba(0,0,0,0.25-0.50)` |
| Input bg | `#FFFFFF` | `#303030` |
| Top bar | `#1A1A1A` | `#1A1A1A` |

---

## Data Visualization Colors

### Categorical Palette
Use these in order for multi-series charts:
```
#2C6ECB  -- Blue (primary data)
#008060  -- Green
#B98900  -- Yellow
#D72C0D  -- Red
#9C6ADE  -- Purple
#00A0AC  -- Teal
#E06A16  -- Orange
#B44E8B  -- Pink
#8C9196  -- Gray
#3E4345  -- Dark Gray
```

### Sequential / Gradient Palettes
- Blue: `#EBF5FA` -> `#A4C8E1` -> `#2C6ECB` -> `#1F5199` -> `#002E5D`
- Green: `#F1F8F5` -> `#95C9B4` -> `#008060` -> `#005C43` -> `#002E22`

### Semantic Data Colors
- Positive/up: `#008060` (light) / `#5BBF9A` (dark)
- Negative/down: `#D72C0D` (light) / `#E87A63` (dark)
- Warning/caution: `#B98900` (light) / `#D4A72C` (dark)
- Neutral/reference: `#8C9196`

### Chart Styling Rules
- Chart background: transparent
- Gridlines: `var(--p-color-border-secondary)`, horizontal only
- Axis labels: 12px, `var(--p-color-text-secondary)`, system font stack
- Data labels: 12px, semibold, `var(--p-color-text)`
- Titles: 13px, semibold, `var(--p-color-text)`
- Use `tabular-nums` on all number labels
- Border radius on bars: 4px top corners only

---

## Polaris vs. Tailwind Mapping

For teams familiar with Tailwind, here's how Polaris tokens map:

| Polaris | Nearest Tailwind | Note |
|---------|-----------------|------|
| Surface #FFFFFF | `bg-white` | Same in light mode |
| Surface secondary #F7F7F7 | `bg-gray-50` | Very close |
| Border #C9CCCF | `border-gray-300` | Similar neutral gray |
| Text #303030 | `text-gray-800` | Slightly lighter than gray-900 |
| Text secondary #6D7175 | `text-gray-500` | Close match |
| Brand #008060 | `emerald-700` | Shopify green ~ emerald |
| Interactive #005BD3 | `blue-700` | Polaris blue is similar |
| Critical #D72C0D | `red-600` | Close match |
| Warning #B98900 | `amber-600` | Close match |
| Radius 8px | `rounded-lg` | Polaris default = Tailwind rounded-lg |
| Radius 12px (cards) | `rounded-xl` | |
| Shadow-200 | `shadow-sm` | Similar light shadow |
| Shadow-400 | `shadow-md` | |
| Shadow-600 | `shadow-xl` | |
| Body 13px | between `text-xs` and `text-sm` | No exact Tailwind match |
| Space-400 (16px) | `p-4` / `gap-4` | Direct match |

**Critical differences from Tailwind defaults:**
1. Body text is 13px (no Tailwind equivalent -- use custom size or `text-[13px]`)
2. Border radius is `8px` for most controls, `12px` for cards (Tailwind's `rounded` is 4px)
3. Shadows are softer and directional (Y-offset), not uniform spread
4. Grays are warm/neutral, not cool (unlike Tailwind's default gray/slate)
5. Primary color is green (#008060), not blue
6. Links/interactive color is blue (#005BD3), separate from brand green
7. Borders are very thin (0.66px), thinner than Tailwind's default 1px

---

## Icon System

Polaris uses its own icon set: `@shopify/polaris-icons`

### Icon Sizes
| Size | Dimensions | Usage |
|------|-----------|-------|
| Small | 16px | Inline with text, badges |
| Medium | 20px | Default, nav items, buttons |
| Large | 24px | Standalone, empty states |

### Icon Colors
- Default: `var(--p-color-icon)` (#4A4A4A)
- Secondary: `var(--p-color-icon-secondary)` (#8C9196)
- Interactive: `var(--p-color-icon-interactive)` (#005BD3)
- Brand: `var(--p-color-icon-brand)` (#008060)
- Critical: `var(--p-color-icon-critical)` (#D72C0D)
- Warning: `var(--p-color-icon-warning)` (#B98900)
- Success: `var(--p-color-icon-success)` (#008060)
