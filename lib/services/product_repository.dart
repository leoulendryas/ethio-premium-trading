import '../models/category.dart';
import '../models/product.dart';

class ProductRepository {
  ProductRepository._();

  static final List<Category> categories = [
    const Category(
      id: 'cement',
      nameEn: 'Cement & Concrete',
      nameAm: 'ሲሚንቶና ኮንክሪት',
      descriptionEn: 'High-grade Portland cements, Pozzolana, and ready-mix concrete.',
      descriptionAm: 'ኦፒሲ እና ፒፒሲ ሲሚንቶ፣ የተዘጋጀ ኮንክሪት እና ተያያዥ ምርቶች።',
      icon: 'architecture',
      itemCount: 14,
      imageUrl: 'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
    ),
    const Category(
      id: 'steel',
      nameEn: 'Steel & Rebar',
      nameAm: 'ብረትና ቆርቆሮ',
      descriptionEn: 'Deformed ribbed rebar, H-beams, hollow sections, and roofing sheets.',
      descriptionAm: 'የባለ 12/16/20/24 ቆርቆሮና የሕንፃ ማጠናከሪያ ብረቶች።',
      icon: 'construction',
      itemCount: 22,
      imageUrl: 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
    ),
    const Category(
      id: 'finishing',
      nameEn: 'Finishing Materials',
      nameAm: 'የማጠናቀቂያ ዕቃዎች',
      descriptionEn: 'Porcelain tiles, gypsum boards, premium paints, and sanitary ware.',
      descriptionAm: 'ሴራሚክና ፖርሲሊን፣ ጂፕሰም ቦርድ፣ ቀለሞች እና የውበት ማጠናቀቂያዎች።',
      icon: 'format_paint',
      itemCount: 18,
      imageUrl: 'https://images.unsplash.com/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=800&q=80',
    ),
    const Category(
      id: 'tools',
      nameEn: 'Tools & Equipment',
      nameAm: 'መሣሪያዎችና ማሽኖች',
      descriptionEn: 'Industrial concrete mixers, vibrators, power cutters, and scaffolding.',
      descriptionAm: 'የኮንክሪት ማቡኪያ ማሽኖች፣ ቫይብሬተሮች፣ መቁረጫዎችና የግንባታ እቃዎች።',
      icon: 'build',
      itemCount: 11,
      imageUrl: 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=800&q=80',
    ),
    const Category(
      id: 'plumbing',
      nameEn: 'Pipes & Electrical',
      nameAm: 'የቧንቧና ኤሌክትሪክ ዕቃዎች',
      descriptionEn: 'PPR pressure pipes, PVC conduits, industrial cables, and fittings.',
      descriptionAm: 'የፒፒአር ቧንቧዎች፣ የኤሌክትሪክ ኬብሎች እና የመገጣጠሚያ እቃዎች።',
      icon: 'plumbing',
      itemCount: 16,
      imageUrl: 'https://images.unsplash.com/photo-1541888946425-d0fbb186c5f7?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  static final List<Product> products = [
    const Product(
      id: 'p-dangote-opc',
      nameEn: 'Dangote Ordinary Portland Cement (OPC 42.5R)',
      nameAm: 'ዳንጎቴ ኦፒሲ ሲሚንቶ (OPC 42.5R)',
      categoryId: 'cement',
      categoryNameEn: 'Cement & Concrete',
      categoryNameAm: 'ሲሚንቶና ኮንክሪት',
      priceEtb: 1850.0,
      unitEn: 'Quintal (50kg bag)',
      unitAm: 'ኩንታል (ባለ 50 ኪ.ግ)',
      rating: 4.9,
      reviewCount: 128,
      imageUrl: 'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1541888946425-d0fbb186c5f7?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'High-early-strength Portland cement formulated for multi-story concrete frames, structural columns, suspended slabs, and heavy civil infrastructure. Delivers rapid curing and supreme load resistance conforming to ES EN 197-1.',
      descriptionAm:
          'ለከፍተኛ ሕንፃዎች፣ ለአምዶችና ለኮንክሪት ስራዎች የተዘጋጀ ከፍተኛ ጥንካሬ ያለው ኦፒሲ 42.5R ሲሚንቶ። ፈጣን የማድረቅ አቅምና አስተማማኝ የመሸከም አቅም ያለው ምርጥ ሲሚንቶ።',
      specs: {
        'Material Composition': 'Ordinary Portland Clinker 95% + Gypsum 5%',
        'Grade Standard': 'ES EN 197-1 / CEM I 42.5R',
        'Compressive Strength (28-day)': '≥ 52.5 MPa',
        'Packaging': '50 kg Tear-Resistant Kraft Paper Sack',
        'Factory Location': 'Muger Valley, Oromia, Ethiopia',
        'Application': 'Reinforced Foundations, Bridge Piers, Columns',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-rebar-16mm',
      nameEn: 'Deformed Ribbed Steel Rebar Ø 16mm (Grade 60)',
      nameAm: 'ባለ 16 ሚ.ሜ የተሸነሸነ የሕንፃ ብረት (Grade 60)',
      categoryId: 'steel',
      categoryNameEn: 'Steel & Rebar',
      categoryNameAm: 'ብረትና ቆርቆሮ',
      priceEtb: 145000.0,
      unitEn: 'Ton (Approx. 53 bars of 12m)',
      unitAm: 'ቶን (በግምት 53 ባለ 12 ሜትር ብረት)',
      rating: 4.9,
      reviewCount: 94,
      imageUrl: 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Hot-rolled high-yield deformed ribbed carbon steel bars engineered for heavy seismic tension reinforcement in residential and commercial developments. Certified under Ethiopian Conformity Assessment (ECAE).',
      descriptionAm:
          'ለከፍተኛ የመሬት መንቀጥቀጥና ክብደት መቋቋም የተመረተ የባለ 16 ሚሜ የሕንፃ ማጠናከሪያ ብረት። የኢትዮጵያ ደረጃዎች ኤጀንሲ የተረጋገጠ ጥራት።',
      specs: {
        'Standard': 'ASTM A615 / ES ISO 6935-2 Grade 60',
        'Diameter': '16 mm Nominal Diameter',
        'Bar Length': '12.0 Meters Standard',
        'Yield Strength': '≥ 420 N/mm²',
        'Tensile Strength': '≥ 620 N/mm²',
        'Country of Origin': 'Ethiopian Heavy Steel Mills',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-derba-ppc',
      nameEn: 'Derba Pozzolana Portland Cement (PPC 32.5N)',
      nameAm: 'ደርባ ፒፒሲ ሲሚንቶ (PPC 32.5N)',
      categoryId: 'cement',
      categoryNameEn: 'Cement & Concrete',
      categoryNameAm: 'ሲሚንቶና ኮንክሪት',
      priceEtb: 1650.0,
      unitEn: 'Quintal (50kg bag)',
      unitAm: 'ኩንታል (ባለ 50 ኪ.ግ)',
      rating: 4.8,
      reviewCount: 112,
      imageUrl: 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Pozzolanic cement formulated for plastering, masonry block-laying, floor screed, and general concrete works with enhanced sulfate resistance and low heat of hydration.',
      descriptionAm:
          'ለመርገፍ፣ ለግንብ ማያያዣ፣ ለኮንክሪት ንጣፍና ለጠቅላላ የግንባታ ስራ የሚሆን አስተማማኝ የደርባ ፒፒሲ ሲሚንቶ።',
      specs: {
        'Grade': 'ES EN 197-1 CEM II/B-P 32.5N',
        'Weight': '50 kg per sack',
        'Initial Setting Time': '≥ 75 minutes',
        'Color': 'Uniform Slate Gray',
        'Suitability': 'Blockwork, Plaster, Substructure Mortar',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-rebar-12mm',
      nameEn: 'Deformed Ribbed Steel Rebar Ø 12mm (Grade 60)',
      nameAm: 'ባለ 12 ሚ.ሜ የተሸነሸነ የሕንፃ ብረት (Grade 60)',
      categoryId: 'steel',
      categoryNameEn: 'Steel & Rebar',
      categoryNameAm: 'ብረትና ቆርቆሮ',
      priceEtb: 148000.0,
      unitEn: 'Ton (Approx. 94 bars of 12m)',
      unitAm: 'ቶን (በግምት 94 ባለ 12 ሜትር ብረት)',
      rating: 4.8,
      reviewCount: 78,
      imageUrl: 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Essential rebar for floor slab reinforcement, stirrups, lintels, and pre-cast concrete elements. Uniform ribs ensure maximum bonding with concrete.',
      descriptionAm:
          'ለሰሌዳ (Slab) ማጠናከሪያ፣ ለቀለበት (Stirrups) እና ለሊንቴል ስራ የሚሆን ተመራጭ የባለ 12 ሚሜ ብረት።',
      specs: {
        'Standard': 'ASTM A615 / ES ISO 6935-2',
        'Diameter': '12 mm',
        'Bar Length': '12.0 Meters',
        'Tensile Strength': '≥ 620 N/mm²',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-ega-roofing',
      nameEn: 'EGA 500 Heavy Gauge Corrugated Roofing Sheets (0.5mm)',
      nameAm: 'ኢጂኤ 500 ወፍራም የጣሪያ ቆርቆሮ (0.5 ሚሜ)',
      categoryId: 'steel',
      categoryNameEn: 'Steel & Rebar',
      categoryNameAm: 'ብረትና ቆርቆሮ',
      priceEtb: 2400.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.9,
      reviewCount: 65,
      imageUrl: 'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Galvanized and color-coated trapezoidal profile roofing sheet. Highly resistant to harsh sunlight, seasonal rains, and corrosion. Available in Charcoal Gray, Dark Red, and Forest Green.',
      descriptionAm:
          'ከፍተኛ ጥራት ያለው ባለ ቀለም የጣሪያ ቆርቆሮ፤ ዝናብንና ጸሐይን የሚቋቋም ረጅም እድሜ ያለው።',
      specs: {
        'Profile': 'EGA 500 Trapezoidal Rib',
        'Thickness': '0.50 mm Real Gauge',
        'Coating': 'Alu-Zinc Anti-Rust Polymer Coat',
        'Standard Length': '6.0 Meters (Custom Cut on Request)',
      },
      isFeatured: true,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-porcelain-tiles',
      nameEn: 'Glazed Porcelain Floor Tiles 60x60cm (Italian Statuario)',
      nameAm: 'ፖርሲሊን የቤት ወለል ንጣፍ 60x60 ሳ.ሜ (ጣሊያን ዲዛይን)',
      categoryId: 'finishing',
      categoryNameEn: 'Finishing Materials',
      categoryNameAm: 'የማጠናቀቂያ ዕቃዎች',
      priceEtb: 1950.0,
      unitEn: 'Square Meter (1.44 m² per box)',
      unitAm: 'ካሬ ሜትር (1.44 ካሬ በካርቶን)',
      rating: 4.9,
      reviewCount: 89,
      imageUrl: 'https://images.unsplash.com/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Ultra-durable, scratch-resistant rectified porcelain floor tile with mirror-gloss marble finish. Ideal for living rooms, luxury lobbies, conference halls, and upscale commercial spaces.',
      descriptionAm:
          'የማይጫር፣ የማያንጸባርቅና ለማጽዳት ምቹ የሆነ ውብ የሳሎንና የቢሮ ወለል ንጣፍ ፖርሲሊን።',
      specs: {
        'Size': '600 mm x 600 mm Rectified Edge',
        'Water Absorption': '< 0.05% Vitrified',
        'Surface Finish': 'High-Mirror Nano Polished Glaze',
        'Box Packaging': '4 pcs / 1.44 m² per Carton',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-gypsum-board',
      nameEn: 'Premium Moisture-Resistant Gypsum Board (12.5mm)',
      nameAm: 'ውሃ የማያሳልፍ ጂፕሰም ቦርድ (12.5 ሚሜ)',
      categoryId: 'finishing',
      categoryNameEn: 'Finishing Materials',
      categoryNameAm: 'የማጠናቀቂያ ዕቃዎች',
      priceEtb: 1150.0,
      unitEn: 'Board (1.2m x 2.4m sheet)',
      unitAm: 'ቦርድ (ባለ 1.2 x 2.4 ሜትር)',
      rating: 4.7,
      reviewCount: 43,
      imageUrl: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'High-density drywall gypsum plasterboard treated with silicone additives to prevent moisture damage. Perfect for suspended decorative ceilings, partition walls, and wet areas.',
      descriptionAm:
          'ለቤት ጣሪያ ውበት (ኮርኒስ) እና ለክፍል መከፋፈያ የሚሆን እርጥበት የማይበላሸው ጠንካራ ጂፕሰም ቦርድ።',
      specs: {
        'Dimensions': '1200 mm x 2400 mm x 12.5 mm',
        'Edge Profile': 'Tapered Edge for Seamless Jointing',
        'Fire Rating': 'Class A Non-Combustible Core',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-exterior-paint',
      nameEn: 'Weather-Shield Exterior Acrylic Paint (20L Drum)',
      nameAm: 'የውጭ ግድግዳ ዘላቂ አክሪሊክ ቀለም (20 ሊትር)',
      categoryId: 'finishing',
      categoryNameEn: 'Finishing Materials',
      categoryNameAm: 'የማጠናቀቂያ ዕቃዎች',
      priceEtb: 7800.0,
      unitEn: '20 Liter Bucket',
      unitAm: 'ባለ 20 ሊትር ባልዲ',
      rating: 4.8,
      reviewCount: 52,
      imageUrl: 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          '100% pure acrylic exterior emulsion formulated with UV-blocker pigments and anti-fungal technology. Tested to withstand Addis Ababa rain cycles and intense high-altitude sunlight.',
      descriptionAm:
          'ከፍተኛ ጥራት ያለው የውጭ ግድግዳ ቀለም፤ ፀሐይና ዝናብ የማያደበዝዘው ለረጅም አመታት የሚቆይ።',
      specs: {
        'Volume': '20 Liters',
        'Coverage': '140 - 160 m² per 2 coats',
        'Drying Time': 'Touch dry 45 min, recoat 4 hours',
        'Washability': 'Over 5,000 scrub cycles certified',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-concrete-mixer',
      nameEn: 'Heavy-Duty Diesel Concrete Mixer (500L Capacity)',
      nameAm: 'ባለ 500 ሊትር በዲዝል የሚሰራ የኮንክሪት ማቡኪያ ማሽን',
      categoryId: 'tools',
      categoryNameEn: 'Tools & Equipment',
      categoryNameAm: 'መሣሪያዎችና ማሽኖች',
      priceEtb: 340000.0,
      unitEn: 'Unit (Complete with Towing Hitch)',
      unitAm: 'አንድ ፍሬ (ከመሳቢያ ጎማ ጋር)',
      rating: 5.0,
      reviewCount: 31,
      imageUrl: 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Site-towable reversible hydraulic tilting-drum concrete mixer powered by a high-torque 10HP air-cooled diesel engine. Built with hardened steel drum blades for continuous daily site shifts.',
      descriptionAm:
          'በቀላሉ ተጎትቶ ወደ የትኛውም ሳይት የሚንቀሳቀስ በዲዝል ሞተር የሚሰራ ጠንካራ የኮንክሪት ማቡኪያ ማሽን።',
      specs: {
        'Drum Capacity': '500 Liters (Batch output: 350L)',
        'Engine': '10 HP 4-Stroke Air-Cooled Diesel',
        'Towing': 'Dual Heavy Pneumatic Tyres + Drawbar',
        'Chassis': 'Welded Channel Steel Heavy Beam',
      },
      isFeatured: true,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-ppr-pipes',
      nameEn: 'PPR High-Pressure Water Pipes Ø 25mm (PN 20)',
      nameAm: 'ፒፒአር የውሃ ቧንቧ ባለ 25 ሚሜ (PN 20)',
      categoryId: 'plumbing',
      categoryNameEn: 'Pipes & Electrical',
      categoryNameAm: 'የቧንቧና ኤሌክትሪክ ዕቃዎች',
      priceEtb: 480.0,
      unitEn: 'Piece (4m length)',
      unitAm: 'ፍሬ (ባለ 4 ሜትር)',
      rating: 4.8,
      reviewCount: 67,
      imageUrl: 'https://images.unsplash.com/photo-1541888946425-d0fbb186c5f7?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1541888946425-d0fbb186c5f7?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Polypropylene Random Copolymer pressure pipes for domestic and commercial sanitary hot and cold water distribution. Resists scale deposits and internal corrosion for 50+ year service life.',
      descriptionAm:
          'ለሞቀና ለቀዘቀዘ ንጹህ ውሃ ማስተላለፊያ የሚሆን ዝገት የማይበላው አስተማማኝ ፒፒአር ቧንቧ።',
      specs: {
        'Nominal Size': '25 mm Outside Diameter',
        'Pressure Class': 'PN 20 (20 Bar Rated)',
        'Length': '4.0 Meters per piece',
        'Standard': 'DIN 8077 / 8078 Certified',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
  ];

  static List<Product> getFeaturedProducts() {
    return products.where((p) => p.isFeatured).toList();
  }

  static List<Product> getPopularProducts() {
    return products.where((p) => p.isPopular).toList();
  }

  static Product? getProductById(String id) {
    try {
      return products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<Product> getRelatedProducts(String categoryId, String currentProductId) {
    return products
        .where((p) => p.categoryId == categoryId && p.id != currentProductId)
        .take(3)
        .toList();
  }
}
