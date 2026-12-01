# Lorna Care — website concept v2 (modern refresh)

A modernised one-page site and refreshed brand for **Lorna Care**, senior support in Dallas, Plano & Arlington.

**Preview:** open `index.html` in a browser (keep the `assets` folder beside it).

## Brand refresh

### Tagline
**Care that feels like home.**

Replaces "Here to serve you." Shorter, benefit-led, and it names the thing families want: care at home that doesn't feel clinical.

Alternates if you want options:
- *Your routine. Our care.*
- *Everyday care, made personal.*
- *Help at home, the way they like it.*

### Logo
`assets/logo.svg` (full lockup) · `assets/logo-mark.svg` (icon/favicon)

- **The mark:** an open circle of care (an embrace) in deep teal. A coral dot sits in the opening: the person at the centre of care, or a bit of warmth like a sunrise. A small heart sits inside.
- **The wordmark:** lowercase `lorna care` in Outfit, with **lorna** bold and *care* light.
- It keeps the original teal identity and adds coral as a warm accent.

### Typography
[Outfit](https://fonts.google.com/specimen/Outfit) (Google Fonts), weights 300–800. Big headlines pair **bold + light** (e.g. "**Care that feels** like home.").

### Colour
| Token | Hex | Use |
|---|---|---|
| Deep teal | `#052C30` / `#073B40` | Hero, dark sections |
| Teal | `#0D5C63` / `#14808A` | Brand, links |
| Mint | `#9FE7D6` / `#E6F7F2` | Highlights, icon tiles |
| Coral | `#FF8A65` / `#FFE6DB` | Calls to action, accents |
| Sand | `#FAF6EE` | Light section backgrounds |

### Dark mode
- Follows the visitor's device setting automatically. The toggle (sun/moon) in the nav overrides it, and the choice is remembered.
- The theme is applied before the page draws, so there is no white flash.
- **Brand colours don't change.** Coral, mint, teal, the deep-teal sections, the hero and the photos look the same in both themes. Only neutrals swap (page background, cards, text grey, borders), plus a lighter teal (`#7FD6CB`) for teal *text* so it stays readable.
- The logo uses its reversed version on dark (mint → teal arc, mint heart, same coral dot).
- All text passes WCAG AA contrast in both themes (body text 15:1, secondary text 6.6:1 or higher, teal text 8.3:1 or higher in dark).
- The toggle is a real button with an `aria-pressed` state and a "Switch to … mode" label, and every control has a visible coral focus ring for keyboard users.

## What's new in v2
- Floating glass navigation bar, and a dark hero with an arched photo and floating info cards
- Scrolling coral strip listing the services
- Founder quote with an initials avatar, plus three short "why us" points
- Bento-grid services layout with line icons and hover lift
- "Lorna promise" section with an arched image crop and large numbered list
- Step cards for the four-step process
- Map with pulsing pins for the service area
- Accessible FAQ (`<details>`) and a modern request form
- Oversized wordmark footer, and a floating call/request bar on mobile
- Sections fade in on scroll; all motion is disabled for `prefers-reduced-motion`

All factual copy and scope boundaries from v1 are kept. Nothing new is claimed (no "licensed", "insured", "24/7" and so on).

## Verify before public launch (carried over from v1)
1. Texas licence category / HCSSA requirements and licence number
2. Legal business name and structure
3. Insurance and bonding (publish only if verified)
4. Caregiver model (Elizabeth only, or employees/contractors)
5. Screening and training claims (only with records)
6. Exact personal-care tasks permitted
7. Medication boundary (pickup only, no administration)
8. Rates and payment options
9. Availability and response time
10. Secure form and privacy policy (replace the mailto form)
11. Domain and professional email
12. Real photography and genuine testimonials (the current images are prototype images)
