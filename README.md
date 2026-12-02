# Lorna Care — website concept v3

A modern one-page site for **Lorna Care**: home care and pet care across Dallas–Fort Worth (Dallas, Fort Worth, Arlington, Plano, Richardson, Irving, Denton, McKinney and Frisco).

The site names no individual: the contact person is described as **our Senior Manager**.

**Live:** https://lornacare.net. It's hosted on Cloudflare and deploys automatically from `main`. GitHub Pages is turned off, so there's no duplicate copy.
**Preview locally:** open `index.html` in a browser (keep the `assets` folder beside it).

## Brand

### Logo — the exact business-card logo
The emblem is cut straight from the business card artwork, so its outline is identical. The teal background is made transparent.

| File | Use |
|---|---|
| `assets/emblem-teal.png` | Header and favicon (on light backgrounds) |
| `assets/emblem-white.png` | On dark backgrounds (care-finder result) |
| `assets/logo-card-teal.png` | Full stacked logo: emblem, LORNA CARE and tagline, teal |
| `assets/logo-card-white.png` | Full stacked logo, white |

- **Header:** the emblem plus `LORNA CARE` in **Cinzel** (Google Fonts, the classical serif closest to the card) over *Compassion in every moment*.
- **Footer:** keeps the earlier large `lornacare` wordmark.
- The PNGs are 4× upscales of the card image. For print or large signage, ask the designer for the original vector (SVG/AI/PDF) file.

### Taglines
- Site tagline: **Care that feels like home.**
- From the card, used in the copy: *Compassion in every moment* · *Care you can trust, comfort they deserve.*
- The card's four values (**Compassion · Comfort · Trust · Community**) appear under About.

### Typography & colour
[Outfit](https://fonts.google.com/specimen/Outfit), weights 300–800.

**White backgrounds, black text, green accents, with warm coral and sand touches.** Coral marks the main call-to-action buttons, the pet-care cards and the map pins; sand (beige) is used for cards and soft panels. Every colour is a CSS token at the top of `index.html` and `assets/legal.css`, so a dark theme later is a single extra block of tokens.

| Token | Hex | Use |
|---|---|---|
| `--bg` / `--surface` | `#FFFFFF` | Page and card backgrounds |
| `--soft` | `#F7F8F8` | Alternate sections (neutral off-white) |
| `--ink` / `--black` | `#0B0F0E` | Text, black CTA band and buttons |
| `--muted` | `#5D6665` | Secondary text |
| `--line` / `--line-2` | `#E3E7E6` / `#CFD6D5` | Borders and dividers |
| `--green` / `--green-2` | `#0D5C63` / `#14808A` | Brand green (matches the logo): buttons, icons, highlights |
| `--coral` / `--coral-2` | `#FF8A65` / `#F7774F` | Main call-to-action buttons, map pins, star ratings |
| `--coral-soft` | `#FFE6DB` | Pet-care cards, feedback prompt, scope notes |
| `--sand` / `--sand-2` | `#FAF6EE` / `#EFE6D6` | Beige cards and panels, footer wordmark |

## Services (match the card, plus pet care)
Companion care · Personal care · Senior care · Meal prep · Errands · Meds pick-up (pickup only, no administration) · Light housekeeping · **Pet care (new)**

**Hours:** flexible **4 · 12 · 24-hour** blocks, as on the card.

## Care finder (interactive guide)
Four quick steps (who it's for → what would help → how much time → where) lead to a personalised starting care plan.

- **Every step allows multiple answers** (several people, services, care blocks and cities), and Next unlocks once something is picked. Choosing "My pet" ticks Pet care automatically.
- The request form uses the same multi-select chips for who, services, care block and city (at least one city is required). "Send my plan" ticks them for the visitor.
- Each step slides in the direction you're going, the answer cards appear one after another, and a progress rail and step dots show where you are.
- The finished plan arrives with a small burst of brand-coloured sparks, then shows the recommended services.
- **Send my plan** fills in the request form (who, services, care block, city, a written summary), scrolls to it and highlights it.
- Keyboard and screen-reader friendly: options are buttons that announce whether they're selected, and the step area announces each new question.

## Request form → care@lornacare.net
The form sends directly through [FormSubmit](https://formsubmit.co) to **care@lornacare.net**, which Cloudflare Email Routing forwards to the Gmail inbox. Visitors no longer need an email app.

- **One-time activation:** the first submission on the live site triggers a FormSubmit activation email to care@lornacare.net. Click **Activate Form** in it. Requests arrive after that.
- Optional, after activation: FormSubmit also gives you a random alias string. Swap it in for the email address in `FORM_ENDPOINT` (in `index.html`) so the address isn't visible in the page source.
- Each request arrives as a table: first and last name, phone, email, city, who care is for, care block, service, timing and details. Replying goes straight to the visitor when they gave an email.
- A hidden "honeypot" field catches spam bots.
- If sending fails, the visitor sees the phone number plus a one-click "send it from your email app" fallback, so no request is lost.
- Check the Gmail spam folder for the first few requests and mark them "Not spam".

## Feedback journey
`feedback.html` → https://lornacare.net/feedback. Send this link to clients and families after care starts. It's also linked from the contact section and the footer, and is hidden from search engines (`noindex`).

1. **Star rating.** Stars preview on hover, pop in when chosen, and work with arrow keys. The page moves on by itself.
2. **Branches by rating.** 4–5 stars asks "What did we do well?"; 1–3 stars asks "What should we improve?" Both use tap-to-select chips.
3. **Comments.** Happy clients get an opt-in box to share their words on the site (first name and city only). Unhappy clients are asked if they'd like our Senior Manager to call.
4. **About you.** Optional, unless a call back was requested, in which case a phone or email is required.
5. **Thank you.** An animated heart and a burst of sparks.
   - Once `GOOGLE_REVIEW_URL` (at the top of the script in `feedback.html`) is filled in, everyone is offered "Share it on Google" plus "Copy my words".
   - The Google link is shown for **every** rating on purpose: Google bans "review gating" (inviting only happy customers).
- Submissions go to care@lornacare.net through the same form service, with subjects like "Feedback: ★★★★★ from Mary" or "… (please call back)".

## Legal pages
- `privacy.html` → https://lornacare.net/privacy: what the form collects, FormSubmit / Cloudflare / Google as service providers, no cookies or trackers, no selling, rights requests answered within 45 days, children, health-information warning.
- `terms.html` → https://lornacare.net/terms: non-medical / not-emergency, care only under a written agreement, the care finder is a guide, IP, disclaimers, limitation of liability, Texas law.
- Both pages share `assets/legal.css`, are linked in the footer and the form note, and are dated December 2, 2026.
- **Have a Texas attorney review both pages before relying on them**, especially once the legal business name, licensing and insurance are confirmed. Update the policy if analytics or cookies are ever added.

## City and service pages (SEO)
18 landing pages, generated from one data file:

- **9 city pages:** `home-care-<city>-tx.html`, served at `/home-care-dallas-tx` and so on, for Dallas, Fort Worth, Arlington, Plano, Richardson, Irving, Denton, McKinney and Frisco.
  - Each has its own intro, local context, the areas it covers, three city-specific FAQs and links to nearby cities.
  - Each also has the eight service cards, a non-medical scope note and the four-step "how care starts".
- **9 service pages:** `services/<slug>.html`: companion care, personal care, senior care, 24-hour care, pet care, meal prep, errands, prescription pickup and light housekeeping.
  - Each covers what's included, what's not, who it helps, scheduling, related services, FAQs and links to all nine cities.
- **Structured data** on every page: Service, BreadcrumbList and FAQPage.
- **Links:** the home page's city chips and service cards link to these pages, and every footer lists all cities and services.

**To edit or add a page:** change `tools/pages.json`, then run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build-pages.ps1
```

This rebuilds all 18 pages and `sitemap.xml`. Commit the generated files too: the host serves them as plain HTML.

Neighbourhood names are listed "including areas such as", and every page says to call to confirm availability for an address. Remove any area that isn't actually served.

## SEO foundations
- `robots.txt` and `sitemap.xml` (21 URLs: home, privacy, terms, 9 city pages, 9 service pages). The build script regenerates the sitemap.
- LocalBusiness schema (URL, logo, image, the nine cities, services as an offer catalogue; no individual is named) and FAQPage schema that matches the visible FAQs.
- Canonical URL `https://lornacare.net/`, plus Open Graph and Twitter share tags using the hero photo.
- The full SEO plan (keywords, page map, Google Business Profile, content calendar, KPIs, 90-day roadmap) is a separate shared document.

## Smoothness
- A thin scroll-progress bar runs along the top. The nav tightens as you scroll and highlights the section you're in.
- Sections and cards fade in one after another as you scroll, using one shared easing curve.
- The hamburger icon turns into an × and the menu drops in.
- All motion switches off for visitors whose device is set to reduce motion.

## Verify before public launch
1. **Texas licensing:** the card says "Group Home & Residential Care Provider", and the site offers personal care and 24-hour blocks. Confirm the HCSSA / licence category and number covers these.
2. Legal business name and structure
3. Insurance and bonding (publish only if verified)
4. Caregiver model (Senior Manager only, or employees/contractors), especially for 24-hour care
5. Screening and training claims (only with records)
6. Exact personal-care tasks permitted
7. Medication boundary (pickup only, no administration)
8. Rates and payment options, including pet care pricing
9. Availability and response time
10. Privacy policy (the form now goes through FormSubmit, a third-party service)
11. ~~Domain and professional email~~: done (lornacare.net, care@lornacare.net)
12. Real photography and genuine testimonials (the current images are prototype images)
