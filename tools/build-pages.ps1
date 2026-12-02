# Generates the city pages (home-care-<city>-tx.html), the service pages (services/<slug>.html)
# and sitemap.xml from tools/pages.json.
# Run from the repo root:  powershell -NoProfile -ExecutionPolicy Bypass -File tools\build-pages.ps1
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding $false
$data = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'pages.json'), $utf8) | ConvertFrom-Json
$site = 'https://lornacare.net'
$today = (Get-Date).ToString('yyyy-MM-dd')
$phone = '469-345-1426'

function Enc([string]$s) { return [System.Net.WebUtility]::HtmlEncode($s) }

$icons = @{
  chat  = '<path d="M21 11.5a8.4 8.4 0 0 1-12.3 7.4L3 20l1.2-5.1A8.4 8.4 0 1 1 21 11.5z"/><path d="M8.5 11.5h.01M12 11.5h.01M15.5 11.5h.01"/>'
  user  = '<circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/>'
  heart = '<path d="M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10z"/>'
  clock = '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>'
  paw   = '<circle cx="6.5" cy="10.5" r="1.9"/><circle cx="10" cy="6.2" r="1.9"/><circle cx="14.5" cy="6.2" r="1.9"/><circle cx="18" cy="10.5" r="1.9"/><path d="M8 17.6c0-2.6 2-5.3 4.2-5.3s4.3 2.7 4.3 5.3c0 1.7-1.4 2.6-2.9 2.3-.6-.1-.9-.6-1.4-.6s-.8.5-1.4.6C9.3 20.2 8 19.3 8 17.6z"/>'
  meal  = '<path d="M3 12h18a9 9 0 0 1-18 0z"/><path d="M8 8c0-1.4 1-1.8 1-3.2M12 8c0-1.4 1-1.8 1-3.2M16 8c0-1.4 1-1.8 1-3.2"/>'
  bag   = '<path d="M5 8h14l-1.2 12H6.2z"/><path d="M9 8V6a3 3 0 0 1 6 0v2"/>'
  pill  = '<path d="M10.5 3.5a5 5 0 0 1 7 7l-7 7a5 5 0 0 1-7-7z"/><path d="M7 7l7 7"/>'
  home  = '<path d="M3 11l9-7 9 7v9a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1z"/><path d="M9 21v-6h6v6"/>'
}
function Icon($k) { return '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' + $icons[$k] + '</svg>' }

$cityUrl = @{}; foreach ($c in $data.cities) { $cityUrl[$c.slug] = "home-care-$($c.slug)-tx" }
$svcBySlug = @{}; foreach ($s in $data.services) { $svcBySlug[$s.slug] = $s }

function JsonLd($obj) { return '<script type="application/ld+json">' + ($obj | ConvertTo-Json -Depth 12 -Compress) + '</script>' }

function Page($p) {
  # $p: title, description, canonical, pre (path prefix), crumbs (html), tag, h1, lead, facts (array), body (html), side (html), ld (array of objects), current
  $pre = $p.pre; $homeHref = if ($pre) { $pre } else { './' }
  $facts = ($p.facts | ForEach-Object { '<span>' + (Enc $_) + '</span>' }) -join ''
  $lds = ($p.ld | ForEach-Object { JsonLd $_ }) -join "`n  "
  $cityLinks = ($data.cities | ForEach-Object { $u = $pre + $cityUrl[$_.slug]; $cur = if ($p.current -eq $cityUrl[$_.slug]) { ' aria-current="page"' } else { '' }; '<a href="' + $u + '"' + $cur + '>' + (Enc $_.name) + '</a>' }) -join ''
  $svcLinks = ($data.services | ForEach-Object { $u = $pre + 'services/' + $_.slug; $cur = if ($p.current -eq ('services/' + $_.slug)) { ' aria-current="page"' } else { '' }; '<a href="' + $u + '"' + $cur + '>' + (Enc $_.name) + '</a>' }) -join ''
@"
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>$(Enc $p.title)</title>
  <meta name="description" content="$(Enc $p.description)">
  <meta name="theme-color" content="#FFFFFF">
  <link rel="canonical" href="$($p.canonical)">
  <meta property="og:title" content="$(Enc $p.title)">
  <meta property="og:description" content="$(Enc $p.description)">
  <meta property="og:type" content="website">
  <meta property="og:url" content="$($p.canonical)">
  <meta property="og:image" content="$site/assets/lorna_care_hero.jpg">
  <meta name="twitter:card" content="summary_large_image">
  <link rel="icon" type="image/png" href="$($pre)assets/emblem-teal.png">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="$($pre)assets/legal.css">
  <link rel="stylesheet" href="$($pre)assets/pages.css">
  $lds
</head>
<body>
  <a class="skip" href="#main">Skip to main content</a>
  <header class="top">
    <div class="wrap">
      <a class="brand" href="$homeHref" aria-label="Lorna Care home">
        <img src="$($pre)assets/emblem-teal.png" alt="" width="148" height="162">
        <span class="wm"><b>LORNA CARE</b><small>Compassion in every moment</small></span>
      </a>
      <div class="navlinks"><a href="$($homeHref)#services">Services</a><a href="$($homeHref)#areas">Areas</a><a href="$($homeHref)#finder">Care finder</a><a href="$($homeHref)#faq">FAQs</a><a class="btn btn-coral" href="$($homeHref)#contact">Request care <span class="ar">&rarr;</span></a></div>
    </div>
  </header>

  <main id="main">
    <section class="band">
      <div class="wrap">
        <nav class="crumbs" aria-label="Breadcrumb">$($p.crumbs)</nav>
        <span class="tag">$(Enc $p.tag)</span>
        <h1>$(Enc $p.h1)</h1>
        <p class="lead">$(Enc $p.lead)</p>
        <div class="acts"><a class="btn btn-coral" href="$($homeHref)#contact">Request a care conversation <span class="ar">&rarr;</span></a><a class="btn btn-line" href="tel:+14693451426">Call $phone</a></div>
        <div class="facts">$facts</div>
      </div>
    </section>

    <div class="wrap pg">
      <article>
$($p.body)
      </article>
      <aside class="side">
$($p.side)
      </aside>
    </div>

    <div class="wrap">
      <div class="cta"><div><h2>Not sure what you need yet?</h2><p>Answer four quick questions in the care finder and get a starting plan in seconds.</p></div><a class="btn btn-coral" href="$($homeHref)#finder">Open the care finder <span class="ar">&rarr;</span></a></div>
    </div>
  </main>

  <footer>
    <div class="wrap">
      <div class="foot-links"><b>Areas</b><nav aria-label="Areas we serve">$cityLinks</nav><b>Services</b><nav aria-label="Services">$svcLinks</nav></div>
      <p class="fwm" aria-hidden="true">lorna<span>care</span></p>
      <div class="frow">
        <span>Care that feels like home.</span>
        <nav aria-label="Footer"><a href="$homeHref">Home</a><a href="$($homeHref)#contact">Contact</a><a href="$($pre)guides/">Guides</a><a href="$($pre)feedback">Feedback</a><a href="$($pre)privacy">Privacy</a><a href="$($pre)terms">Terms</a></nav>
        <span>&copy; 2026 Lorna Care</span>
      </div>
    </div>
  </footer>
</body>
</html>
"@
}

function SideBox($pre, $cityName) {
  $homeHref = if ($pre) { $pre } else { './' }
  $where = if ($cityName) { " in $(Enc $cityName)" } else { '' }
  @"
        <div class="box">
          <h3>Talk to us</h3>
          <p>Tell us what's happening now. We'll help you work out a practical starting point for care$where.</p>
          <a class="btn btn-coral" href="$($homeHref)#contact">Request care <span class="ar">&rarr;</span></a>
          <a class="btn btn-line" href="tel:+14693451426">Call $phone</a>
        </div>
        <div class="box sand">
          <div class="row"><span>Care blocks</span><b>4 &middot; 12 &middot; 24 hrs</b></div>
          <div class="row"><span>Email</span><b><a href="mailto:care@lornacare.net">care@lornacare.net</a></b></div>
          <div class="row"><span>Care type</span><b>Non-medical</b></div>
        </div>
"@
}

function Faq($faqs) {
  $items = ($faqs | ForEach-Object { '<details><summary>' + (Enc $_[0]) + '</summary><p>' + (Enc $_[1]) + '</p></details>' }) -join "`n"
  return '<div class="faq">' + $items + '</div>'
}
function FaqLd($faqs) {
  return [ordered]@{ '@context' = 'https://schema.org'; '@type' = 'FAQPage'; mainEntity = @($faqs | ForEach-Object { [ordered]@{ '@type' = 'Question'; name = $_[0]; acceptedAnswer = [ordered]@{ '@type' = 'Answer'; text = $_[1] } } }) }
}
function Crumbs($items) {
  # items: array of @(name, url-or-$null)
  return ($items | ForEach-Object { if ($_[1]) { '<a href="' + $_[1] + '">' + (Enc $_[0]) + '</a>' } else { '<b>' + (Enc $_[0]) + '</b>' } }) -join '<span>/</span>'
}
function CrumbLd($items) {
  $i = 0
  return [ordered]@{ '@context' = 'https://schema.org'; '@type' = 'BreadcrumbList'; itemListElement = @($items | ForEach-Object { $i++; [ordered]@{ '@type' = 'ListItem'; position = $i; name = $_[0]; item = $_[2] } }) }
}
$provider = [ordered]@{ '@type' = 'LocalBusiness'; name = 'Lorna Care'; url = "$site/"; telephone = '+1-469-345-1426'; email = 'care@lornacare.net'; logo = "$site/assets/emblem-teal.png" }
$steps = '<ol class="steps4"><li><b>Tell us what you need</b>Who needs support and which parts of the day feel hardest.</li><li><b>Talk through the routine</b>Preferences, tasks, timing and the best family contact.</li><li><b>Confirm the plan</b>Scope, a 4, 12 or 24-hour schedule, rate and start date.</li><li><b>Begin care</b>Care starts as agreed and adjusts as needs change.</li></ol>'

$sitemap = New-Object System.Collections.Generic.List[string]
$sitemap.Add("$site/"); $sitemap.Add("$site/privacy"); $sitemap.Add("$site/terms")
# Hand-written guides in /guides are added automatically (index.html is the hub at /guides/).
$guideDir = Join-Path $root 'guides'
if (Test-Path $guideDir) {
  $sitemap.Add("$site/guides/")
  Get-ChildItem $guideDir -Filter *.html | Where-Object { $_.Name -ne 'index.html' } | Sort-Object Name | ForEach-Object { $sitemap.Add("$site/guides/" + $_.BaseName) }
}

# ---------- City pages ----------
foreach ($c in $data.cities) {
  $url = $cityUrl[$c.slug]; $canon = "$site/$url"; $n = $c.name
  $svcCards = ($data.services | ForEach-Object {
    $cls = if ($_.slug -eq 'pet-care') { 'svc-card pet' } else { 'svc-card' }
    '<a class="' + $cls + '" href="services/' + $_.slug + '"><i>' + (Icon $_.icon) + '</i><b>' + (Enc $_.name) + ' in ' + (Enc $n) + '</b><small>' + (Enc $_.lead) + '</small><em>Learn more &rarr;</em></a>'
  }) -join "`n"
  $areas = ($c.areas | ForEach-Object { '<span>' + (Enc $_) + '</span>' }) -join ''
  $near = ($c.nearby | ForEach-Object { $nc = $data.cities | Where-Object slug -eq $_; '<a href="' + $cityUrl[$_] + '">Home care in ' + (Enc $nc.name) + '</a>' }) -join ''
  $body = @"
        <h2>Home care in $(Enc $n), shaped around the person</h2>
        <p class="intro">$(Enc $c.intro)</p>
        <p>$(Enc $c.local)</p>
        <p>$(Enc $c.angle)</p>
        <h2>Care services in $(Enc $n)</h2>
        <div class="svc-grid">$svcCards</div>
        <p class="scope-note">Lorna Care provides non-medical home care. We don't provide nursing, medical care or medication administration, and we're not an emergency service. For a medical emergency, call 911.</p>
        <h2>Where we help in $(Enc $n)</h2>
        <p>We serve homes across $(Enc $n) ($(Enc $c.county)), including areas such as:</p>
        <div class="chips">$areas</div>
        <p>Availability depends on your address and the hours you need, so call <a href="tel:+14693451426">$phone</a> to confirm.</p>
        <h2>How care starts</h2>
        $steps
        <h2>Home care in $(Enc $n): questions families ask</h2>
        $(Faq $c.faqs)
        <h2>Nearby areas we serve</h2>
        <div class="chips">$near</div>
"@
  $crumbItems = @(@('Home', './', "$site/"), @('Areas', './#areas', "$site/#areas"), @("$n, TX", $null, $canon))
  $ld = @(
    [ordered]@{ '@context' = 'https://schema.org'; '@type' = 'Service'; name = "Home care in $n, TX"; serviceType = 'Non-medical home care'; provider = $provider; areaServed = [ordered]@{ '@type' = 'City'; name = $n; containedInPlace = [ordered]@{ '@type' = 'State'; name = 'Texas' } }; hasOfferCatalog = [ordered]@{ '@type' = 'OfferCatalog'; name = "Home care services in $n"; itemListElement = @($data.services | ForEach-Object { [ordered]@{ '@type' = 'Offer'; itemOffered = [ordered]@{ '@type' = 'Service'; name = $_.name; url = "$site/services/$($_.slug)" } } }) } },
    (CrumbLd $crumbItems),
    (FaqLd $c.faqs)
  )
  $html = Page @{
    title = "Home Care in $n, TX | Senior and Pet Care | Lorna Care"
    description = "Flexible, non-medical home care in $n, TX: companion care, personal care, senior care, meals, errands, light housekeeping and pet care in 4, 12 or 24-hour blocks."
    canonical = $canon; pre = ''; crumbs = (Crumbs $crumbItems); tag = "Home care in $n, TX"
    h1 = "Home care in $n that feels like home"; lead = "Flexible, non-medical care at home in $n, TX: companionship, personal care, meals, errands, light housekeeping and pet care in 4, 12 or 24-hour blocks."
    facts = @('4, 12 or 24-hour blocks', '8 home care services', "Serving $n and nearby"); body = $body; side = (SideBox '' $n); ld = $ld; current = $url
  }
  [IO.File]::WriteAllText((Join-Path $root "$url.html"), $html, $utf8)
  $sitemap.Add($canon)
}

# ---------- Service pages ----------
$svcDir = Join-Path $root 'services'; if (-not (Test-Path $svcDir)) { New-Item -ItemType Directory $svcDir | Out-Null }
# Related family guide for each service page (hand-written pages in /guides).
$guides = @{
  'signs'   = @('signs-parent-needs-help-at-home', '12 signs your parent needs help at home', 'What to look for on your next visit, and how to bring it up kindly.')
  'cvp'     = @('companion-care-vs-personal-care', 'Companion care vs. personal care', 'What each includes, who each fits, and when to combine them.')
  'respite' = @('respite-care-for-family-caregivers', 'Respite care for family caregivers', 'How to take a real break while someone you trust steps in.')
  'pets'    = @('pet-care-for-seniors', 'Keeping a beloved pet at home as a parent ages', 'How pet care keeps older owners and their pets together.')
}
$guides['med'] = @('medical-vs-non-medical-home-care', 'Medical vs. non-medical home care, explained', 'What each includes, who provides it, and how families use both.')
$guides['choose'] = @('how-to-choose-a-home-caregiver', 'How to choose a home caregiver: 12 questions to ask', 'What to ask any provider, and the red flags to watch for.')
$guideFor = @{ 'companion-care' = 'cvp'; 'personal-care' = 'cvp'; '24-hour-care' = 'respite'; 'pet-care' = 'pets'; 'prescription-pickup' = 'med'; 'senior-care' = 'choose' }
foreach ($s in $data.services) {
  $canon = "$site/services/$($s.slug)"
  $inc = ($s.includes | ForEach-Object { '<li>' + (Enc $_) + '</li>' }) -join ''
  $good = ($s.goodFor | ForEach-Object { '<li>' + (Enc $_) + '</li>' }) -join ''
  $pairs = ($s.pairs | ForEach-Object { $ps = $svcBySlug[$_]; $cls = if ($_ -eq 'pet-care') { 'svc-card pet' } else { 'svc-card' }; '<a class="' + $cls + '" href="' + $_ + '"><i>' + (Icon $ps.icon) + '</i><b>' + (Enc $ps.name) + '</b><small>' + (Enc $ps.lead) + '</small><em>Learn more &rarr;</em></a>' }) -join "`n"
  $cities = ($data.cities | ForEach-Object { '<a href="../' + $cityUrl[$_.slug] + '">' + (Enc $s.name) + ' in ' + (Enc $_.name) + '</a>' }) -join ''
  $gk = if ($guideFor.ContainsKey($s.slug)) { $guideFor[$s.slug] } else { 'signs' }
  $g = $guides[$gk]
  $guideCard = '<ul class="guide-list one"><li><a href="../guides/' + $g[0] + '"><small>Family guide</small><b>' + (Enc $g[1]) + '</b><small>' + (Enc $g[2]) + '</small><em>Read the guide &rarr;</em></a></li></ul>'
  $body = @"
        <h2>What $(Enc $s.name.ToLower()) looks like</h2>
        <p class="intro">$(Enc $s.intro)</p>
        <h2>What's included</h2>
        <ul class="ticks">$inc</ul>
        <p class="scope-note">$(Enc $s.notIncluded)</p>
        <h2>Who it helps</h2>
        <ul class="who">$good</ul>
        <h2>Scheduling: 4, 12 or 24-hour blocks</h2>
        <p>$(Enc $s.schedule)</p>
        <h2>How care starts</h2>
        $steps
        <h2>Pairs well with</h2>
        <div class="svc-grid">$pairs</div>
        <h2>Helpful guide</h2>
        $guideCard
        <h2>$(Enc $s.name) questions</h2>
        $(Faq $s.faqs)
        <h2>$(Enc $s.name) across Dallas-Fort Worth</h2>
        <div class="chips">$cities</div>
"@
  $crumbItems = @(@('Home', '../', "$site/"), @('Services', '../#services', "$site/#services"), @($s.name, $null, $canon))
  $ld = @(
    [ordered]@{ '@context' = 'https://schema.org'; '@type' = 'Service'; name = $s.name; serviceType = $s.name; description = $s.description; provider = $provider; areaServed = @($data.cities | ForEach-Object { [ordered]@{ '@type' = 'City'; name = $_.name } }) },
    (CrumbLd $crumbItems),
    (FaqLd $s.faqs)
  )
  $html = Page @{
    title = $s.title; description = $s.description; canonical = $canon; pre = '../'; crumbs = (Crumbs $crumbItems); tag = "$($s.name) across Dallas-Fort Worth"
    h1 = $s.h1; lead = $s.lead; facts = @('4, 12 or 24-hour blocks', 'Non-medical care', '9 cities across DFW'); body = $body; side = (SideBox '../' $null); ld = $ld; current = "services/$($s.slug)"
  }
  [IO.File]::WriteAllText((Join-Path $svcDir "$($s.slug).html"), $html, $utf8)
  $sitemap.Add($canon)
}

# ---------- Sitemap ----------
$xml = '<?xml version="1.0" encoding="UTF-8"?>' + "`n" + '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' + "`n" + (($sitemap | ForEach-Object { "  <url>`n    <loc>$_</loc>`n    <lastmod>$today</lastmod>`n  </url>" }) -join "`n") + "`n</urlset>`n"
[IO.File]::WriteAllText((Join-Path $root 'sitemap.xml'), $xml, $utf8)
"Built $($data.cities.Count) city pages, $($data.services.Count) service pages, sitemap with $($sitemap.Count) URLs."
