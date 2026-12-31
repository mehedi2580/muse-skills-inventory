# Shopify Polaris — Component Patterns & Layout

Full CSS patterns for `polaris-design-system.md`. Open when building a specific component or the admin frame and you need exact padding, sizes, or state values.

## Component Patterns

### Buttons
```css
/* Primary (filled green) */
background: var(--p-color-bg-fill-brand); /* #008060 */
color: var(--p-color-text-brand-on-bg-fill); /* #FFFFFF */
border-radius: var(--p-border-radius-200); /* 8px */
min-height: 36px;
padding: 6px 16px;
font-size: 13px; /* bodyMd */
font-weight: 600;
line-height: 20px;
border: none;
cursor: pointer;
transition: background var(--p-motion-duration-150) var(--p-motion-ease);

/* Primary hover */
background: var(--p-color-bg-fill-brand-hover); /* #006E52 */

/* Primary active */
background: var(--p-color-bg-fill-brand-active); /* #005C43 */

/* Secondary (default/plain) */
background: var(--p-color-bg-fill-secondary); /* #F7F7F7 */
color: var(--p-color-text); /* #303030 */
border: var(--p-border-width-0165) solid var(--p-color-border); /* 0.66px solid #C9CCCF */
border-radius: var(--p-border-radius-200); /* 8px */

/* Secondary hover */
background: var(--p-color-bg-fill-secondary-hover); /* #F1F1F1 */

/* Tertiary / Plain */
background: transparent;
color: var(--p-color-text-link); /* #005BD3 */
text-decoration: underline;
border: none;
padding: 2px 6px;

/* Destructive / Critical */
background: var(--p-color-bg-fill-critical); /* #D72C0D */
color: var(--p-color-text-critical-on-bg-fill); /* #FFFFFF */

/* Disabled (all variants) */
background: var(--p-color-bg-fill-disabled); /* #EBEBEB */
color: var(--p-color-text-disabled); /* #8C9196 */
pointer-events: none;

/* Focus ring (all variants) */
box-shadow: 0 0 0 2px #005BD3;
outline: 1px solid transparent;

/* Button sizes */
/* Micro: min-height 20px, padding 0 6px, font-size 12px */
/* Slim: min-height 28px, padding 2px 8px, font-size 12px */
/* Medium (default): min-height 36px, padding 6px 16px, font-size 13px */
/* Large: min-height 44px, padding 10px 24px, font-size 15px */

/* Full width */
width: 100%;
display: block;
```

### Cards (LegacyCard / Card)
```css
/* Card */
background: var(--p-color-bg-surface); /* #FFFFFF */
border-radius: var(--p-border-radius-300); /* 12px */
box-shadow: var(--p-shadow-200); /* 0 1px 2px 0 rgba(0,0,0,0.15) */
overflow: hidden;

/* Card with border (no shadow variant) */
background: var(--p-color-bg-surface);
border: var(--p-border-width-025) solid var(--p-color-border-secondary);
border-radius: var(--p-border-radius-300); /* 12px */

/* Card header */
padding: var(--p-space-400); /* 16px */
display: flex;
align-items: center;
justify-content: space-between;

/* Card section */
padding: var(--p-space-400); /* 16px */
border-top: var(--p-border-width-025) solid var(--p-color-border-secondary);

/* Card footer */
padding: var(--p-space-400);
border-top: var(--p-border-width-025) solid var(--p-color-border-secondary);

/* Subdued card section */
background: var(--p-color-bg-surface-secondary); /* #F7F7F7 */
```

### Data Tables
```css
/* Table container */
background: var(--p-color-bg-surface);
border-radius: var(--p-border-radius-300); /* 12px */
overflow: hidden;

/* Table header */
background: var(--p-color-bg-surface-secondary); /* #F7F7F7 */
border-bottom: var(--p-border-width-025) solid var(--p-color-border-secondary);

/* Header cell */
padding: var(--p-space-200) var(--p-space-400); /* 8px 16px */
font-size: 12px;
font-weight: 600;
color: var(--p-color-text-secondary); /* #6D7175 */
text-align: left;

/* Table row */
border-bottom: var(--p-border-width-025) solid var(--p-color-border-secondary);

/* Table cell */
padding: var(--p-space-300) var(--p-space-400); /* 12px 16px */
font-size: 13px;
color: var(--p-color-text);
vertical-align: middle;

/* Row hover */
background: var(--p-color-bg-surface-hover); /* #F7F7F7 */

/* Row selected */
background: var(--p-color-bg-surface-selected); /* #F2F2F2 */

/* Sortable header */
cursor: pointer;
/* Sort icon appears on hover */

/* Numeric column alignment */
text-align: right;
font-variant-numeric: tabular-nums;

/* Totals row */
font-weight: 600;
background: var(--p-color-bg-surface-secondary);
```

### Navigation / Nav
```css
/* Sidebar navigation */
width: 240px;
background: var(--p-color-bg-surface);
border-right: var(--p-border-width-025) solid var(--p-color-border-secondary);
padding: var(--p-space-200) 0;

/* Nav item */
display: flex;
align-items: center;
gap: var(--p-space-200); /* 8px */
padding: var(--p-space-100) var(--p-space-300); /* 4px 12px */
min-height: 32px;
font-size: 13px;
font-weight: 400;
color: var(--p-color-text);
border-radius: var(--p-border-radius-200); /* 8px */
margin: 0 var(--p-space-200); /* 0 8px */
text-decoration: none;
cursor: pointer;

/* Nav item hover */
background: var(--p-color-bg-surface-hover); /* #F7F7F7 */
color: var(--p-color-text);

/* Nav item active/selected */
background: var(--p-color-bg-surface-selected); /* #F2F2F2 */
font-weight: 600;
color: var(--p-color-text);

/* Nav item with icon */
/* Icon: 20px, color: var(--p-color-icon) */

/* Nav section title */
font-size: 12px;
font-weight: 600;
color: var(--p-color-text-secondary);
text-transform: uppercase;
letter-spacing: 0.05em;
padding: var(--p-space-300) var(--p-space-300) var(--p-space-100);

/* Nav sub-item */
padding-left: var(--p-space-800); /* 32px indent */
```

### Top Bar
```css
/* Top bar / Frame header */
height: 56px;
background: #1A1A1A; /* Shopify admin uses dark top bar */
color: #FFFFFF;
display: flex;
align-items: center;
padding: 0 var(--p-space-400);
z-index: var(--p-z-index-11); /* 519 */

/* Search bar within top bar */
background: rgba(255, 255, 255, 0.12);
border-radius: var(--p-border-radius-200); /* 8px */
height: 36px;
color: #FFFFFF;
flex: 1;
max-width: 580px;

/* Top bar icons */
color: rgba(255, 255, 255, 0.8);
/* Hover: color: #FFFFFF */
```

### Inputs / Text Fields
```css
/* Default input */
background: var(--p-color-bg-surface); /* #FFFFFF */
color: var(--p-color-text); /* #303030 */
border: var(--p-border-width-0165) solid var(--p-color-border); /* 0.66px solid #C9CCCF */
border-radius: var(--p-border-radius-200); /* 8px */
padding: var(--p-space-150) var(--p-space-300); /* 6px 12px */
min-height: 36px;
font-size: 13px;
line-height: 20px;

/* Input hover */
border-color: var(--p-color-border-hover); /* #999EA4 */

/* Input focus */
border-color: var(--p-color-border-focus); /* #005BD3 */
box-shadow: 0 0 0 1px var(--p-color-border-focus);
outline: none;

/* Input error / critical */
border-color: var(--p-color-border-critical-secondary); /* #D72C0D */
box-shadow: 0 0 0 1px var(--p-color-border-critical-secondary);

/* Placeholder */
color: var(--p-color-text-secondary); /* #6D7175 */

/* Label */
font-size: 13px;
font-weight: 400;
color: var(--p-color-text);
margin-bottom: var(--p-space-100); /* 4px */

/* Help text */
font-size: 12px;
color: var(--p-color-text-secondary);
margin-top: var(--p-space-100);

/* Disabled */
background: var(--p-color-bg-surface-tertiary); /* #F3F3F3 */
color: var(--p-color-text-disabled);
border-color: var(--p-color-border-disabled);
cursor: not-allowed;
```

### Banners
```css
/* Default / Info banner */
background: var(--p-color-bg-surface-info); /* #EBF5FA */
border-radius: var(--p-border-radius-300); /* 12px */
padding: var(--p-space-300) var(--p-space-400); /* 12px 16px */
border-left: 4px solid var(--p-color-border-info);

/* Success banner */
background: var(--p-color-bg-surface-success); /* #F1F8F5 */
border-left: 4px solid var(--p-color-border-success);

/* Warning banner */
background: var(--p-color-bg-surface-warning); /* #FFF8E6 */
border-left: 4px solid var(--p-color-border-warning);

/* Critical banner */
background: var(--p-color-bg-surface-critical); /* #FFF4F4 */
border-left: 4px solid var(--p-color-border-critical);

/* Banner title */
font-size: 13px;
font-weight: 600;
color: var(--p-color-text);

/* Banner body */
font-size: 13px;
font-weight: 400;
color: var(--p-color-text);
```

### Badges
```css
/* Default badge */
background: var(--p-color-bg-fill-secondary); /* #F7F7F7 */
color: var(--p-color-text); /* #303030 */
border-radius: var(--p-border-radius-full); /* 9999px - pill */
padding: 2px 8px;
font-size: 12px;
font-weight: 400;
line-height: 16px;
display: inline-flex;
align-items: center;

/* Info badge */
background: #E3F0FF;
color: #1F5199;

/* Success badge */
background: #AEE9D1;
color: #0D5334;

/* Warning badge */
background: #FFD79D;
color: #5E4200;

/* Critical badge */
background: #FED3D1;
color: #6E1612;

/* Attention badge */
background: #FFD79D;
color: #5E4200;

/* New badge */
background: var(--p-color-bg-fill-brand); /* #008060 */
color: #FFFFFF;
```

### Modals
```css
/* Backdrop */
background: rgba(0, 0, 0, 0.5);
position: fixed;
inset: 0;
z-index: var(--p-z-index-6); /* 514 */

/* Modal container */
background: var(--p-color-bg-surface);
border-radius: var(--p-border-radius-300); /* 12px */
box-shadow: var(--p-shadow-600);
max-width: 620px;
width: calc(100% - 32px);
max-height: calc(100vh - 64px);
z-index: var(--p-z-index-7); /* 515 */
overflow: hidden;

/* Modal header */
padding: var(--p-space-400) var(--p-space-500); /* 16px 20px */
border-bottom: var(--p-border-width-025) solid var(--p-color-border-secondary);
display: flex;
align-items: center;
justify-content: space-between;

/* Modal title */
font-size: 16px;
font-weight: 600;
line-height: 24px;

/* Modal body */
padding: var(--p-space-500); /* 20px */
overflow-y: auto;

/* Modal footer */
padding: var(--p-space-400) var(--p-space-500); /* 16px 20px */
border-top: var(--p-border-width-025) solid var(--p-color-border-secondary);
display: flex;
justify-content: flex-end;
gap: var(--p-space-200); /* 8px */
```

### Toast / Snackbar
```css
background: var(--p-color-bg-fill); /* #303030 */
color: var(--p-color-text-inverse); /* #FFFFFF */
border-radius: var(--p-border-radius-200); /* 8px */
padding: var(--p-space-300) var(--p-space-400); /* 12px 16px */
box-shadow: var(--p-shadow-600);
font-size: 13px;
min-height: 44px;
display: flex;
align-items: center;
z-index: var(--p-z-index-5); /* 513 */
```

### Popover
```css
background: var(--p-color-bg-surface);
border-radius: var(--p-border-radius-300); /* 12px */
box-shadow: var(--p-shadow-400);
border: var(--p-border-width-025) solid var(--p-color-border-secondary);
z-index: var(--p-z-index-2); /* 400 */
min-width: 200px;
max-width: 400px;
overflow: hidden;
```

### Tabs
```css
/* Tab container */
display: flex;
border-bottom: var(--p-border-width-025) solid var(--p-color-border-secondary);

/* Tab item */
padding: var(--p-space-200) var(--p-space-400); /* 8px 16px */
font-size: 13px;
font-weight: 400;
color: var(--p-color-text-secondary);
border: none;
background: transparent;
cursor: pointer;
position: relative;
white-space: nowrap;

/* Tab hover */
color: var(--p-color-text);
background: var(--p-color-bg-surface-hover);

/* Tab active/selected */
color: var(--p-color-text);
font-weight: 400;
/* Green bottom border indicator */
border-bottom: 3px solid var(--p-color-border-brand); /* #008060 */
margin-bottom: -1px;

/* Fitted tabs (full width) */
flex: 1;
text-align: center;
```

### Checkbox & Radio
```css
/* Checkbox */
width: 18px;
height: 18px;
border: var(--p-border-width-050) solid var(--p-color-border); /* 2px */
border-radius: var(--p-border-radius-100); /* 4px */
background: var(--p-color-bg-surface);

/* Checkbox checked */
background: var(--p-color-bg-fill-brand); /* #008060 */
border-color: var(--p-color-bg-fill-brand);

/* Radio */
width: 18px;
height: 18px;
border: var(--p-border-width-050) solid var(--p-color-border);
border-radius: var(--p-border-radius-full); /* circle */

/* Radio selected */
border-color: var(--p-color-bg-fill-brand);
/* Inner dot: 8px, #008060 */
```

### Select
```css
/* Select input */
appearance: none;
background: var(--p-color-bg-surface);
border: var(--p-border-width-0165) solid var(--p-color-border);
border-radius: var(--p-border-radius-200); /* 8px */
padding: var(--p-space-150) var(--p-space-800) var(--p-space-150) var(--p-space-300);
min-height: 36px;
font-size: 13px;
color: var(--p-color-text);
/* Chevron icon positioned right */
```

### Loading / Skeleton
```css
/* Skeleton body text */
height: 8px;
background: var(--p-color-bg-fill-tertiary); /* #F3F3F3 */
border-radius: var(--p-border-radius-100); /* 4px */
animation: pulse 1.5s ease-in-out infinite;

/* Skeleton display text */
height: 28px;

/* Skeleton thumbnail */
width: 40px;
height: 40px;
border-radius: var(--p-border-radius-100);

@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.4; }
}
```

### Spinner
```css
width: 20px; /* small */
width: 44px; /* large */
color: var(--p-color-bg-fill-brand); /* #008060 */
animation: spin 500ms linear infinite;
```

### Pagination
```css
/* Pagination button */
min-width: 36px;
min-height: 36px;
border-radius: var(--p-border-radius-200); /* 8px */
border: var(--p-border-width-0165) solid var(--p-color-border);
background: var(--p-color-bg-surface);
display: inline-flex;
align-items: center;
justify-content: center;
```

---

## Layout Patterns

### App Frame (Standard Shopify Admin Layout)

Dark top bar (56px, `#1A1A1A`, full width) above a 240px side nav and a scrollable, padded content area.

### App Shell Dimensions
| Element | Value |
|---------|-------|
| Top bar height | `56px` |
| Navigation width | `240px` |
| Navigation collapsed | `0px` (hidden on mobile) |
| Page max-width | `752px` (narrow), `998px` (standard), `100%` (full-width) |
| Page padding | `var(--p-space-400)` to `var(--p-space-600)` |
| Content vertical spacing | `var(--p-space-400)` |

### Breakpoints
| Name | Value | Usage |
|------|-------|-------|
| xs | `0px` | Mobile portrait |
| sm | `490px` | Mobile landscape |
| md | `768px` | Tablet |
| lg | `1040px` | Desktop (nav appears) |
| xl | `1440px` | Large desktop |

### Page Layout
```css
/* Standard page */
max-width: 998px;
margin: 0 auto;
padding: var(--p-space-400); /* 16px mobile */
padding: var(--p-space-600); /* 24px desktop */

/* Full-width page */
max-width: 100%;

/* Narrow page */
max-width: 752px;

/* Page header */
margin-bottom: var(--p-space-400);

/* Page title */
font-size: 20px;
font-weight: 600;
line-height: 24px;
```

### Content Spacing
- Stack items vertically with `var(--p-space-400)` (16px) gap
- Card grid: use CSS grid with `var(--p-space-400)` gap
- Section spacing: `var(--p-space-600)` to `var(--p-space-800)`
- Inline element gap: `var(--p-space-200)` (8px)

---

## Resource List / Index Table

```css
/* Resource list item */
padding: var(--p-space-300) var(--p-space-400); /* 12px 16px */
border-bottom: var(--p-border-width-025) solid var(--p-color-border-secondary);
display: flex;
align-items: center;
gap: var(--p-space-300); /* 12px */
cursor: pointer;

/* Hover */
background: var(--p-color-bg-surface-hover);

/* Selected */
background: var(--p-color-bg-surface-selected);

/* Index table header (sticky) */
position: sticky;
top: 0;
z-index: var(--p-z-index-1);
background: var(--p-color-bg-surface-secondary);
padding: var(--p-space-200) var(--p-space-400);
font-size: 12px;
font-weight: 600;
```

---

## Thumbnail / Avatar

```css
/* Small */
width: 24px; height: 24px;
border-radius: var(--p-border-radius-100); /* 4px */

/* Medium */
width: 40px; height: 40px;
border-radius: var(--p-border-radius-100);

/* Large */
width: 60px; height: 60px;
border-radius: var(--p-border-radius-100);

/* Extra large */
width: 80px; height: 80px;
border-radius: var(--p-border-radius-150);

/* Avatar (circular) */
border-radius: var(--p-border-radius-full); /* 9999px */

/* Initials fallback */
background: var(--p-color-bg-fill-secondary);
color: var(--p-color-text-secondary);
font-weight: 600;
font-size: 12px; /* small */ / 14px; /* medium */
display: flex;
align-items: center;
justify-content: center;
```
