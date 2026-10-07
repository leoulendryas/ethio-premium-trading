# Ethio Premium Trading — Build Guide

This file is the build spec for this project. Follow it as the source of truth for scope, structure, brand, and priorities. A few open questions the client left up to you are flagged at the bottom — make a sensible call, note the assumption in code comments, and move on rather than blocking on them.

## 1. Project Snapshot
- **Client / brand:** Ethio Premium Trading — sells construction materials
- **What it is:** A website *and* a mobile app (Play Store), sharing one Flutter codebase, so build for web + mobile from day one rather than web-first-then-port
- **Core job:** visitors browse/filter a product catalog, learn about the company, and either buy directly or request a quote/consultation
- **Audience:** ages 30–50, based in Addis Ababa and other Ethiopian cities, mostly construction-industry, mostly on mobile, ranging from high-end to low-end phones — needs to stay fast and simple to use despite the premium visual style
- **Languages:** English and Amharic (toggle)
- **Timeline:** ~1.5 weeks. **Budget:** full $25k scope.
- **Content ownership after launch:** fixed content, no CMS — the client is fine with direct code edits for updates. Leoul owns maintenance/bug fixes for the first few months.

⚠️ **Reality check on timeline:** 1.5 weeks is tight for a bilingual Flutter web+app build with a full product catalog, cart, Telebirr & CBE payments, and a quote-request flow. Build in this priority order and treat anything past Phase 2 as stretch goals:
- **Phase 1 (MVP, ship first):** Home, Product catalog + filtering, Product detail, Cart/Checkout with Telebirr & CBE, Request-a-Quote flow, About, Contact, FAQ, EN/AM toggle
- **Phase 2:** Reviews/ratings, branch/location pages, testimonials, animations/motion polish
- **Phase 3 / stretch:** anything not explicitly requested — don't build unrequested features

## 2. Tech Stack
- **Frontend:** Flutter (single codebase → web build + Android/iOS app), responsive layouts (don't just scale the mobile layout up — desktop should use the extra space well, per the client's request)
- **Backend/database:** the client said no custom backend is needed, but a product catalog + cart + quote requests + payments **cannot work as a static site** — this needs a real backend. **Recommended: Firebase** (Firestore for products/orders/quotes, Firebase Auth if accounts end up needed, Cloud Storage for product images). Firebase pairs natively with Flutter and is fast to stand up within this timeline — flag this correction to the client rather than silently skipping a backend.
- **Payments:** **Telebirr** (`0952161601`) and **CBE** (`1000798561859` - Ethio Premium Trading PLC) direct corporate transfers, with **Verify.ET** instant bank receipt verification.
- **Hosting:** client mentioned "free Vercel or something" as a placeholder until their domain is ready. Since the backend is Firebase, **Firebase Hosting** is the more natural fit (one platform, generous free tier, works cleanly with Flutter web builds) — use that unless told otherwise. Domain is being purchased separately; point it at hosting once ready.
- **Standalone project** — not connected to Gara Ethiopia or any other existing codebase/backend; separate repo.

## 3. Brand & Visual Design System
- **Tone:** modern, bold, professional, premium/expensive — not playful, not minimal-quiet
- **Colors:** red / black / white (no exact hex given — suggested starting palette below, adjust once the real logo lands):
  - Black (backgrounds, dark mode base): `#000000`
  - Cards & containers (dark gray on black): `#1E1E1E`
  - Deep surface (headers/footers/drawers): `#121212`
  - Red (accent — CTAs, highlights, motion/animated details, some text): `#FF1800`
  - White (text on dark, light-mode background): `#FFFFFF`
  - Light-mode surface: `#F6F6F6`
  - Use red boldly, not as a tiny accent — large color blocks are welcome
- **Logo:** still being designed by the client — use a placeholder logo mark for now, swap in later
- **Typography:**
  - The requested font "Gortezka" doesn't match any real, licensable typeface — nothing by that name exists on Google Fonts, Fontshare, or major foundries, so it's likely a misremembered name. **Suggested substitute: [Clash Display](https://www.fontshare.com/fonts/clash-display)** (free, bold, geometric, premium feel — a close match to what was described) for headings.
  - Body text: **Poppins** (client's own suggestion)
  - Amharic script support: **Noto Sans Ethiopic** (free, full Ethiopic coverage, pairs cleanly with Poppins) for any Amharic body/heading text
  - Headline size: generously large, spacious tracking — text should feel roomy, not cramped
- **Shape language:** sharp corners (no rounded corners), with shadow/depth — not flat design
- **Layout:** full-width sections, freeform/editorial (not a rigid uniform grid) — let some sections take more visual weight than others rather than equal-sized blocks throughout. Airy, generous spacing. Reference point: apple.com's pacing and content-first hero sections.
- **Light & dark mode:** support both
- **Motion:** this is a major part of the brief — scroll-triggered animations throughout, gradients, and rotating product/material imagery as the user scrolls. Build this genuinely well, but:
  - ⚠️ This directly tensions with the client's other requirement to support low-end/slow-connection phones. Implement with performance guardrails: lazy-load offscreen animations, keep rotation/parallax effects to CSS/Flutter-native transforms (avoid heavy JS-equivalent overhead), and consider a `prefers-reduced-motion`-style fallback or a lighter animation tier for low-end devices rather than disabling motion outright.
- **Buttons:** hover/press effects
- **Icons:** line icons + filled icons (pick one icon family, e.g. Phosphor or Lucide, use consistently)
- **Imagery:** no real product photography yet — use stock imagery for now (source construction-material stock photos; flag exact picks to the client before final use)
- **Components confirmed needed:** accordions (FAQ), modals, image gallery (products), search bar (global + on product listing)
- **Confirmed NOT needed:** live chat widget, stat/counter blocks, interactive maps, background video, carousels (undecided — use your judgment, simple is fine)

## 4. Pages — Wireframe & Draft Copy
Multiple separate pages (not a single-page scroller). Every headline/body line below is **draft placeholder copy** — good enough to build and launch with, but the client should read it over before going fully live, especially anything describing the company's history or claims (I don't have real facts about the business, only the brand direction they gave me).

**Not needed:** blog, careers page, standalone pricing page, standalone app-download page (app will simply be published to Play Store)

**Global navigation:** responsive nav (top bar / adapts by screen size), 6–7 items max, EN/AM toggle, cart icon, footer with sitemap links, social icons, and contact info on every page.

**Amharic — key UI strings** (short/low-risk, safe to ship; anything longer than this should go through a native speaker before launch):

| English | Amharic (draft) |
|---|---|
| Home | ዋና ገጽ |
| Products | ምርቶች |
| About | ስለ እኛ |
| Request a Quote | ዋጋ ጠይቅ |
| Contact | ያግኙን |
| Add to Cart | ወደ ጋሪ ጨምር |
| Checkout | ክፍያ ፈጽም |
| Search | ፈልግ |

---

### 4.1 Home
**Wireframe (top → bottom):**
1. Sticky nav — logo, links, language toggle, cart icon
2. Hero — full-width, rotating/animated material imagery per the motion brief, headline + subhead + two CTA buttons
3. Value-prop strip — 4 short items with icons, horizontal row (stack on mobile)
4. Category grid — 4 clickable cards linking into the filtered catalog
5. Featured products — 4–6 items, image / name / price / quick "Add to Cart"
6. About teaser — short blurb + "Learn More" link into the About page
7. CTA banner — push toward Request a Quote
8. Footer

**Draft copy:**
- Hero headline: **"Quality Construction Materials, Delivered Right."**
- Hero subhead: *"From cement to steel, source everything your project needs — trusted by builders across Ethiopia."*
- CTA buttons: **Browse Products** / **Request a Quote**
- Value props: **Premium Quality** — "Every material meets rigorous standards before it reaches your site." · **Fast Turnaround** — "Get what you need, when your project needs it." · **Trusted by Builders** — "Serving contractors across Addis Ababa and beyond." · **Fair Pricing** — "Straightforward pricing, no surprises."
- Category section heading: **"Shop by Category"** (placeholder categories: Cement & Concrete, Steel & Rebar, Tools & Equipment, Finishing Materials — confirm real taxonomy with client)
- Featured products heading: **"Popular This Month"**
- About teaser: *"Ethio Premium Trading supplies contractors, builders, and developers across Ethiopia with reliable, high-quality construction materials."* CTA: **About Us**
- CTA banner: **"Have a Large Project?"** / *"Get a custom quote tailored to your job — no obligation."* Button: **Request a Quote**

### 4.2 Products / Catalog
**Wireframe:** page header → search bar → filter sidebar (desktop) / filter drawer (mobile: category, price range, sort) → product grid (image, name, price, short spec line, quick Add to Cart) → pagination.

**Draft copy:**
- Header: **"Our Products"**
- Intro line: *"Browse our full range of construction materials — filter by category to find exactly what your project needs."*
- Empty state: *"No products match your filters. Try adjusting your search."*

### 4.3 Product Detail
**Wireframe:** breadcrumb (Home > Category > Product) → image gallery + product info (name, price, short description, quantity selector, Add to Cart, "Request Bulk Quote" secondary button — bulk buyers are a real segment for this audience) → specs table (material, grade, dimensions, weight, unit) → related products row.

**Draft copy:**
- Description template: *"[Product name] — durable, industry-grade [material type], ideal for [use case]. Available in [sizes/specs]."*
- Buttons: **Add to Cart** / **Request Bulk Quote**

### 4.4 About
**Wireframe:** hero banner with brand name → "Our Story" paragraph → "Why Choose Us" (reuse the 4 value props) → CTA into Contact/Quote.

**Draft copy:**
- Hero: **"About Ethio Premium Trading"**
- Story (placeholder — needs client's real details): *"Ethio Premium Trading was founded to give contractors and builders across Ethiopia a reliable source for premium construction materials — from foundation to finish. We work with trusted suppliers to bring consistent quality, fair pricing, and materials you can count on."*

### 4.5 Request a Quote
**Wireframe:** header → intro line → form (Name, Phone, Email, Company [optional], Materials/Project type, Quantity/Scale, Preferred contact method, Message) → submit → confirmation state.

**Draft copy:**
- Header: **"Request a Quote"**
- Intro: *"Tell us about your project and we'll get back to you with pricing and availability."*
- Button: **Send Request**
- Confirmation: *"Thanks — your request is in. Our team will reach out shortly."*

### 4.6 Cart / Checkout
**Wireframe:** cart (line items with qty stepper, price, remove, subtotal, "Proceed to Checkout") → checkout (delivery details form, order summary, Telebirr & CBE selection / Verify.ET) → confirmation page.

**Draft copy:**
- Empty cart: *"Your cart is empty. Browse our products to get started."*
- Checkout header: **"Checkout"**
- Payment button: **Complete Order (Pay via Telebirr / CBE)**
- Confirmation: *"Order Placed Successfully! Settle payment via Telebirr (0952161601) or CBE (1000798561859) to initiate dispatch. Order #[XXXX]"*

### 4.7 Contact
**Wireframe:** header → intro → contact form (Name, Email, Phone, Message) → contact info block (phone, email, address, hours) → social icons. (No interactive map — out of scope per brief.)

**Draft copy:**
- Header: **"Get in Touch"**
- Intro: *"Have a question or need help finding the right materials? Reach out and our team will respond promptly."*
- Button: **Send Message**

### 4.8 FAQ
**Wireframe:** header → accordion list, grouped by topic (Ordering, Delivery, Payment).

**Draft sample entries (replace/expand with real answers before launch):**
- *"What areas do you deliver to?"* — "We currently deliver to Addis Ababa and surrounding regions. Contact us to confirm availability for your location."
- *"What payment methods do you accept?"* — "We accept direct payments through Telebirr (0952161601) and Commercial Bank of Ethiopia - CBE (1000798561859), with instant Verify.ET receipt verification."
- *"Can I get a quote for a bulk order?"* — "Yes — use our Request a Quote page and we'll respond with pricing."

### 4.9 Branch / Location Pages
**Wireframe (per branch):** header (branch name + city) → address, phone, hours → products/services available at that branch (optional). Needs real branch data from the client (count + details) — this is already flagged as an open item.

### 4.10 Reviews
Embed star rating + review list + "Write a Review" on product pages; optionally feature top reviews as a testimonials block on Home/About (Phase 2).

## 5. Core Features (Phase 1 / MVP)
- Product catalog with **filtering** (by category, price, etc. — define categories based on typical construction-material types: cement, steel/rebar, tools, finishing materials, etc., confirm list with client)
- Product search (in nav + on the catalog page)
- Product detail pages
- Shopping cart + checkout
- **Telebirr & CBE Bank Transfer** payment integration with **Verify.ET** verification
- **Request a Quote** flow (a lightweight booking/consultation form, not full calendar scheduling unless specified)
- Contact form → submits to email, with spam protection (CAPTCHA) and an auto-confirmation email back to the sender
- Real-time form validation
- EN / Amharic language toggle
- Accordions for FAQ

## 6. Phase 2 Features
- On-site product reviews/ratings
- Testimonials section
- Branch/location pages
- Full animation/motion polish (build a basic version in Phase 1, refine here)
- App Store/Play Store banner/link (once the app is actually published)

## 7. Explicitly Out of Scope
No blog, no user accounts/login/dashboard (guest checkout + guest quote requests — revisit only if the client asks later), no live order tracking, no newsletter, no social feed embeds, no downloadable files/brochures, no live chat, no Google Analytics/analytics dashboard, no Google Maps integration, no SMS/WhatsApp integration, no inventory/stock tracking, no admin panel (direct code edits for content changes), no staging environment, no cookie consent banner (Ethiopia has no specific requirement the client flagged), no phase-2 roadmap beyond what's listed above.

## 8. SEO & Performance
- Basic on-page SEO: meta titles/descriptions per page, Open Graph tags for social sharing, sitemap.xml + robots.txt — all low-cost, include by default even though not explicitly requested
- No blog, so no blog-specific SEO structure needed
- Keywords: not supplied — research and propose a starter list (e.g. "construction materials Addis Ababa," "buy cement Ethiopia," "building materials supplier Ethiopia") and note them in code comments or a short handoff doc
- Performance matters a lot given the low-end-device requirement: compress/optimize all images by default, lazy-load below-the-fold content, keep the Flutter web bundle size in check

## 9. Accessibility
No specific accessibility standard was requested, but include the low-cost basics by default: semantic structure, keyboard navigability, descriptive alt text on images (helps SEO too, even though not explicitly requested), reasonable color contrast between the red/black/white palette (test red-on-black and red-on-white for contrast — pure vibrant red on black can be borderline for text; reserve it for large text/accents rather than small body copy).

## 10. Content
- Client needs help writing copy — draft placeholder/real copy for each page in a construction-materials-supplier tone: confident, premium, straightforward (matches the "bold and professional" brand direction)
- Use stock imagery until real product photography is available
- Legal pages (Privacy Policy / Terms of Service): not explicitly requested but recommended given checkout + payment processing is involved — include simple versions

## 11. Handoff
Client wants this buildable for easy hand-off to another developer later — keep the codebase clean, documented, and conventionally structured (standard Flutter project layout, clear folder structure for features/pages/widgets/services, README with setup instructions).

## 12. Open Items to Confirm With the Client
- Exact hex/brand codes once the real logo is delivered
- Number and location of branches (for the branch/location pages)
- Product categories/filter taxonomy
- Roughly how many products to launch with
- Contact form field list
- Whether social login (Google/Facebook) is worth adding later
