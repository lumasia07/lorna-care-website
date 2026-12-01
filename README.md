# Lorna Care — website concept v3

A modern one-page site for **Lorna Care**: home care and pet care in Dallas, Plano & Arlington.

**Live:** https://lumasia07.github.io/lorna-care-website/
**Preview locally:** open `index.html` in a browser (keep the `assets` folder beside it).

## Brand

### Logo — matches the business card
`assets/logo.svg` (full lockup) · `assets/logo-mark.svg` (emblem/favicon)

- **The emblem** is redrawn as clean vector line art from the Lorna Care business card: a house roofline, a four-pane window, a person, and two cupped leaves (care held in open hands).
- It's drawn once in the page as an SVG `<symbol>` and reused in the nav, the care-finder result and the footer. It's teal on light backgrounds and mint on dark.
- **The wordmark** is `LORNA CARE` in letter-spaced capitals (Outfit 600), echoing the card's capitals.

### Taglines
- Site tagline: **Care that feels like home.**
- From the card, used in the copy: *Compassion in every moment* · *Care you can trust, comfort they deserve.*
- The card's four values (**Compassion · Comfort · Trust · Community**) appear under About.

### Typography & colour
[Outfit](https://fonts.google.com/specimen/Outfit), weights 300–800.

| Token | Hex | Use |
|---|---|---|
| Deep teal | `#052C30` / `#073B40` | Hero, dark sections |
| Teal | `#0D5C63` / `#14808A` | Brand, logo, links |
| Mint | `#9FE7D6` / `#E6F7F2` | Highlights, icon tiles |
| Coral | `#FF8A65` / `#FFE6DB` | Calls to action, accents |
| Sand | `#FAF6EE` | Light section backgrounds |

## Services (match the card, plus pet care)
Companion care · Personal care · Senior care · Meal prep · Errands · Meds pick-up (pickup only, no administration) · Light housekeeping · **Pet care (new)**

**Hours:** flexible **4 · 12 · 24-hour** blocks, as on the card.

## Care finder (interactive guide)
Four quick steps (who it's for → what would help → how much time → where) lead to a personalised starting care plan.

- Choosing "My pet" ticks Pet care automatically. Steps with one answer move on by themselves; "What would help" accepts several answers.
- Each step slides in the direction you're going, the answer cards appear one after another, and a progress rail and step dots show where you are.
- The finished plan arrives with a small burst of brand-coloured sparks, then shows the recommended services.
- **Send my plan to Elizabeth** fills in the request form (who, services, care block, city, a written summary), scrolls to it and highlights it.
- Keyboard and screen-reader friendly: options are buttons that announce whether they're selected, and the step area announces each new question.

## Smoothness
- A thin scroll-progress bar runs along the top. The nav tightens as you scroll and highlights the section you're in.
- Sections and cards fade in one after another as you scroll, using one shared easing curve.
- The hamburger icon turns into an × and the menu drops in.
- All motion switches off for visitors whose device is set to reduce motion.

## Verify before public launch
1. **Texas licensing:** the card says "Group Home & Residential Care Provider", and the site offers personal care and 24-hour blocks. Confirm the HCSSA / licence category and number covers these.
2. Legal business name and structure
3. Insurance and bonding (publish only if verified)
4. Caregiver model (Elizabeth only, or employees/contractors), especially for 24-hour care
5. Screening and training claims (only with records)
6. Exact personal-care tasks permitted
7. Medication boundary (pickup only, no administration)
8. Rates and payment options, including pet care pricing
9. Availability and response time
10. Secure form and privacy policy (replace the mailto form)
11. Domain (lornacare.net) and a professional email
12. Real photography and genuine testimonials (the current images are prototype images)
