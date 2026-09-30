# Ethio Premium Trading — Web & Mobile Platform

> **Official Flutter Codebase for Web & Android/iOS Apps**  
> Supplying contractors, builders, and developers across Addis Ababa and Ethiopia with certified, premium construction materials.

---

## 🏗️ 1. Project Overview

- **Brand:** Ethio Premium Trading S.C.
- **Industry:** Commercial & Structural Construction Materials (Ordinary Portland Cement, Deformed Steel Rebar, Porcelain Tiles, Finishing Materials, Heavy Equipment).
- **Core Functionality:**
  - Full product catalog with live search, category filtering, and price sliders.
  - Image gallery, interactive technical specifications tables, and related materials.
  - Seamless shopping cart with Ethiopian VAT (15%) and dynamic site delivery calculations.
  - **Chapa Payment Gateway** integration supporting **Telebirr**, **CBE Birr**, **Awash Birr**, and Debit/Credit Cards.
  - Contractor **Request a Quote (RFQ)** flow with custom bill of quantities specifications.
  - **Instant English ↔ Amharic (አማርኛ)** toggle across all screens.
  - Dark & Light mode themes featuring a bold architectural design system with razor-sharp corners (`BorderRadius.zero`).
  - Interactive 3D rotating material motion visualizer for web and mobile.
  - Dedicated distribution yard/branch directory for Addis Ababa (Bole, Merkato, Kality) and regional hubs (Hawassa).
  - Verified contractor customer reviews, rating calculations, and testimonial showcases.
  - On-page SEO with Open Graph tags, `robots.txt`, and XML sitemaps.

---

## 🎨 2. Brand & Visual Design System

- **Palette:**
  - **Black (`#000000`):** Dark mode background, true pitch black base.
  - **Card Dark Gray (`#1E1E1E`):** Cards, modals, and container surfaces.
  - **Dark Surface (`#121212`):** Headers, drawers, footers, and subtle background surfaces.
  - **Border Dark (`#2E2E2E`):** Architectural boundary lines.
  - **Red Primary (`#FF1800`):** Accent CTAs, active badges, status indicators.
  - **Light Background (`#F6F6F6`):** Clean light mode canvas.
  - **Pure White (`#FFFFFF`):** High readability text and cards.
- **Shape Language:**
  - **Strictly sharp corners throughout** (`BorderRadius.zero`) matching modern industrial/architectural lines. No rounded cards, buttons, or dialogs.
- **Typography:**
  - **Headings & Key Accents:** Space Grotesk with bold architectural presence and clean tracking.
  - **Body Texts:** Poppins for clarity, balance, and high readability.
  - **Amharic Script:** Noto Sans Ethiopic for complete Ethiopic glyph coverage.

---

## 🌐 3. Localization (English & Amharic)

The platform provides a reactive, zero-latency language toggle (`EN` ↔ `አማ`). Key UI mappings:

| English | Amharic |
|---|---|
| Home | ዋና ገጽ |
| Products | ምርቶች |
| Request a Quote | ዋጋ ጠይቅ |
| Branches | ቅርንጫፎች |
| About | ስለ እኛ |
| FAQ | ተደጋጋሚ ጥያቄዎች |
| Contact | ያግኙን |
| Add to Cart | ወደ ጋሪ ጨምር |
| Checkout | ክፍያ ፈጽም |
| Search | ፈልግ |

---

## 💳 4. Ethiopian Chapa Payment Integration

The platform includes a native Chapa integration (`lib/services/chapa_service.dart` and `lib/widgets/chapa_payment_dialog.dart`):
- Generates unique transaction references: `EP-CHAPA-${timestamp}-${random}`.
- Allows customers to select their preferred Ethiopian payment instrument:
  - **Telebirr** (ቴሌብር)
  - **CBE Birr** (የኢትዮጵያ ንግድ ባንክ)
  - **Awash Birr** (አዋሽ ባንክ)
  - **Debit / Credit Cards** (Visa / Mastercard)
- Live verification simulation with PIN/OTP processing states.
- On success, generates an official Order Confirmation record (`EP-XXXXX`) with printable/downloadable tax invoice receipt.

---

## 📂 5. Codebase Structure

```
lib/
├── main.dart                          # App entry point, routing, and Theme setup
├── core/
│   ├── constants/
│   │   ├── app_colors.dart            # Brand palette (Dark/Light/Red)
│   │   └── app_strings.dart           # Complete bilingual EN/AM dictionary
│   └── theme/
│       └── app_theme.dart             # Dark/Light ThemeData with sharp corners
├── models/
│   ├── branch.dart                    # Branch / Depot model
│   ├── cart_item.dart                 # Cart line item model
│   ├── category.dart                  # Material category model
│   ├── order.dart                     # Checkout & order confirmation model
│   ├── product.dart                   # Detailed material specifications
│   ├── quote_request.dart             # Contractor RFQ data model
│   └── review.dart                    # Product review & rating model
├── providers/
│   └── app_state.dart                 # Reactive state (Cart, Locale, Theme, Filters)
├── services/
│   ├── branch_service.dart            # Addis Ababa & regional branch data
│   ├── chapa_service.dart             # Chapa payment processing logic
│   ├── contact_service.dart           # Contact form handler
│   ├── product_repository.dart        # Full catalog dataset with ETB pricing
│   ├── quote_service.dart             # Project RFQ submission and tracking
│   └── review_service.dart            # Contractor ratings and reviews
├── widgets/
│   ├── animated_material_cube.dart    # 3D interactive rotating showcase
│   ├── app_drawer.dart                # Responsive mobile navigation drawer
│   ├── app_footer.dart                # Universal footer with sitemap & badges
│   ├── app_header.dart                # Sticky navigation bar with controls
│   ├── app_store_banner.dart          # Play Store app announcement prompt
│   ├── chapa_payment_dialog.dart      # Interactive Chapa payment sheet
│   ├── product_card.dart              # Sharp high-contrast product card
│   ├── review_modal.dart              # "Write a Review" customer dialog
│   └── section_heading.dart           # Architectural heading with red accent bar
└── screens/
    ├── about_screen.dart              # Company story, credentials & lab testing
    ├── branches_screen.dart           # Bole, Merkato, Kality & Hawassa depots
    ├── cart_screen.dart               # Shopping cart & order calculations
    ├── catalog_screen.dart            # Search, filter sidebar & products grid
    ├── checkout_screen.dart           # Delivery details form & Chapa payment
    ├── contact_screen.dart            # Inquiries, dispatch hotlines & hours
    ├── faq_screen.dart                # Accordion grouped by Ordering/Delivery/Payment
    ├── home_screen.dart               # High-impact Hero with 3D motion & value props
    ├── legal_screen.dart              # Terms of Service & Privacy Policy
    ├── order_confirmation_screen.dart # Order success badge & receipt
    ├── product_detail_screen.dart     # Gallery, specs table, reviews & related
    └── quote_screen.dart              # Commercial contractor RFQ portal
```

---

## 🚀 6. Setup & Execution

### Prerequisites
- Flutter SDK 3.10+ / 3.38+
- Dart SDK 3.10+
- Google Chrome (for web development) or Android Studio / Xcode

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run Tests
```bash
flutter test
```

### 3. Run Locally (Web)
```bash
flutter run -d chrome
```

### 4. Build for Web (Production Release)
```bash
flutter build web --release
```
The compiled static assets will be located in `build/web/` ready for deployment to **Firebase Hosting** or any static host.

### 5. Build for Android (Play Store)
```bash
# Generate APK
flutter build apk --release

# Generate Android App Bundle for Google Play Store upload
flutter build appbundle --release
```

---

## ☁️ 7. Hosting & Deployment

### Firebase Hosting (Recommended)
1. Install Firebase CLI: `npm install -g firebase-tools`
2. Log in: `firebase login`
3. Initialize in project root: `firebase init hosting`
   - Select `build/web` as your public directory.
   - Configure as a single-page app: `Yes`.
4. Deploy:
```bash
flutter build web --release
firebase deploy --only hosting
```

---

## 🔑 8. Chapa API Keys Configuration

To connect live Chapa payment credentials:
1. Open [lib/services/chapa_service.dart](file:///home/leoul/ethio-premium-trading/lib/services/chapa_service.dart).
2. Replace `testPublicKey` with your live secret/public key from your [Chapa Dashboard](https://dashboard.chapa.co/).
3. For server-side webhook verification, configure a Cloud Function or webhook endpoint pointing to your Chapa account callback URL.

---

## 📄 License & Ownership
Copyright © 2026 Ethio Premium Trading S.C. All rights reserved.
Developed for commercial contractor supply operations across Ethiopia.
