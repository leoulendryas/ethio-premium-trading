import '../models/category.dart';
import '../models/product.dart';

class ProductRepository {
  ProductRepository._();

  static final List<Category> categories = [
    const Category(
      id: 'roofing',
      nameEn: 'Roofing Sheets (EGA & CIS) & Tiles',
      nameAm: 'የጣሪያ ቆርቆሮ (ኢጂኤና CIS) እና ታይልስ',
      descriptionEn:
          'Heavy-duty EGA sheets (28, 30, 32, 35 gauge), galvanized corrugated sheets (Adama, Arti, Kaliti, Feres, Peacock, Tila), pre-coated color sheets, and roofing tiles.',
      descriptionAm:
          'ኢጂኤ (28፣ 30፣ 32፣ 35 ጌጅ)፣ የኮሩጌት ቆርቆሮ (አዳማ፣ አርቲ፣ ቃሊቲ፣ ፈረስ፣ ፒኮክ፣ ጥላ)፣ ባለቀለም ቆርቆሮ እና የጣሪያ ታይልስ።',
      icon: 'roofing',
      itemCount: 22,
      imageUrl:
          'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
    ),
    const Category(
      id: 'structural-steel',
      nameEn: 'Structural Steel (ቱቦላሬ / Hollow Sections)',
      nameAm: 'የመዋቅር ብረት (ቱቦላሬ)',
      descriptionEn:
          'Square (SHS) and rectangular (RHS) hollow sections in 80×80, 60×60, 70×50, and 40×40 mm across standard wall thicknesses (1mm to 3mm).',
      descriptionAm:
          'ባለ 80x80፣ 60x60፣ 70x50 እና 40x40 ሚ.ሜ የካሬና ሬክታንግል ቱቦላሬ የመዋቅር ብረቶች በሁሉም ውፍረት (ከ1 እስከ 3 ሚሜ)።',
      icon: 'domain',
      itemCount: 10,
      imageUrl:
          'https://images.unsplash.com/photo-1503387762-592deb58ef4e?auto=format&fit=crop&w=800&q=80',
    ),
    const Category(
      id: 'rebar',
      nameEn: 'Reinforcement Steel / Rebar (ፌሮ)',
      nameAm: 'የአርማታ ብረት (ፌሮ)',
      descriptionEn:
          'High-yield Grade 60 deformed rebar (#8, #10, #12, #16, #20, #24) from Abyssinia, Habesha, AMG, and Turk.',
      descriptionAm:
          'የአቢሲኒያ፣ ሐበሻ፣ ኤኤምጂ እና የቱርክ ባለ #8፣ #10፣ #12፣ #16፣ #20 እና #24 ፌሮ ብረቶች።',
      icon: 'construction',
      itemCount: 6,
      imageUrl:
          'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
    ),
    const Category(
      id: 'cement',
      nameEn: 'Cement (ሲሚንቶ)',
      nameAm: 'ሲሚንቶ',
      descriptionEn:
          'Certified OPC 42.5R and PPC 32.5N cement from Dangote, Habesha, National, Ethio, Mugher, and Lemi.',
      descriptionAm:
          'ከዳንጎቴ፣ ሐበሻ፣ ናሽናል፣ ኢትዮ፣ ሙገር እና ለሚ ፋብሪካዎች የቀረቡ ኦፒሲ እና ፒፒሲ ሲሚንቶዎች።',
      icon: 'architecture',
      itemCount: 6,
      imageUrl:
          'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  static final List<Product> products = [
    // ==========================================
    // 1. EGA ROOFING SHEETS (ኢጂኤ የጣሪያ ቆርቆሮ)
    // Priced per meter (/m)
    // ==========================================
    const Product(
      id: 'p-roof-ega-28',
      nameEn: 'EGA Roofing Sheet - 28 Gauge (0.50mm)',
      nameAm: 'ኢጂኤ የጣሪያ ቆርቆሮ - 28 ጌጅ (0.50 ሚሜ)',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1100.0,
      unitEn: 'Meter',
      unitAm: 'ሜትር',
      rating: 4.9,
      reviewCount: 128,
      imageUrl:
          'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Premium heavy-duty 28 gauge EGA trapezoidal profile roofing sheet. Manufactured from high-tensile steel with anti-corrosion Alu-Zinc protective layer. Priced at 1,100 ETB per meter with custom length cuts available up to 12 meters.',
      descriptionAm:
          'ወፍራም ባለ 28 ጌጅ የኢጂኤ የጣሪያ ቆርቆሮ። ከፍተኛ ጥንካሬ ያለው፣ ዝናብና ፀሐይን የሚቋቋም ረጅም ዕድሜ የሚያገለግል፤ በሜትር 1,100 ብር። በፈለጉት ርዝመት ተቆርጦ የሚዘጋጅ።',
      specs: {
        'Profile': 'EGA Trapezoidal Profile',
        'Gauge': '28 Gauge (approx. 0.50mm thickness)',
        'Price': '1,100 ETB / meter',
        'Effective Width': '1.0 Meter Cover Width',
        'Length Options': 'Custom cut up to 12.0 Meters',
        'Coating': 'Alu-Zinc Anti-Corrosion / Color Coated',
        'Application': 'Heavy Industrial Warehouses, Residential & Commercial Roofs',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-roof-ega-30',
      nameEn: 'EGA Roofing Sheet - 30 Gauge (0.40mm)',
      nameAm: 'ኢጂኤ የጣሪያ ቆርቆሮ - 30 ጌጅ (0.40 ሚሜ)',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 850.0,
      unitEn: 'Meter',
      unitAm: 'ሜትር',
      rating: 4.8,
      reviewCount: 94,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Standard 30 gauge EGA trapezoidal profile sheet, widely used for commercial complexes, schools, and residential roofs. Priced at 850 ETB per meter.',
      descriptionAm:
          'ደረጃውን የጠበቀ ባለ 30 ጌጅ የኢጂኤ የጣሪያ ቆርቆሮ። ለመኖሪያ ቤቶችና ለተለያዩ ሕንፃዎች ተመራጭ ጥራት፤ በሜትር 850 ብር።',
      specs: {
        'Profile': 'EGA Trapezoidal Profile',
        'Gauge': '30 Gauge (approx. 0.40mm thickness)',
        'Price': '850 ETB / meter',
        'Effective Width': '1.0 Meter',
        'Length Options': 'Custom cut to order',
        'Application': 'Residential & Light Commercial Roofing',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-roof-ega-32',
      nameEn: 'EGA Roofing Sheet - 32 Gauge (0.32mm)',
      nameAm: 'ኢጂኤ የጣሪያ ቆርቆሮ - 32 ጌጅ (0.32 ሚሜ)',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 720.0,
      unitEn: 'Meter',
      unitAm: 'ሜትር',
      rating: 4.7,
      reviewCount: 62,
      imageUrl:
          'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Light-duty 32 gauge EGA sheet offering reliable weather resistance at a very competitive price. 720 ETB per meter.',
      descriptionAm:
          'ተመጣጣኝ ዋጋ ያለው ባለ 32 ጌጅ የኢጂኤ ቆርቆሮ፤ ለመካከለኛ ጣሪያና ለግንባታ ማጠርያዎች በሜትር 720 ብር።',
      specs: {
        'Profile': 'EGA Trapezoidal Profile',
        'Gauge': '32 Gauge (approx. 0.32mm thickness)',
        'Price': '720 ETB / meter',
        'Application': 'Secondary Roofing, Sheds, Site Fencing',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-roof-ega-35',
      nameEn: 'EGA Roofing Sheet - 35 Gauge (0.25mm)',
      nameAm: 'ኢጂኤ የጣሪያ ቆርቆሮ - 35 ጌጅ (0.25 ሚሜ)',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 600.0,
      unitEn: 'Meter',
      unitAm: 'ሜትር',
      rating: 4.6,
      reviewCount: 45,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Budget 35 gauge EGA profile sheet for temporary facilities, agricultural sheds, and boundary walls. 600 ETB per meter.',
      descriptionAm:
          'ቀላልና አነስተኛ ወጪ የሚጠይቅ ባለ 35 ጌጅ ኢጂኤ ቆርቆሮ፤ ለአጥርና ለቀላል መጠለያዎች በሜትር 600 ብር።',
      specs: {
        'Profile': 'EGA Trapezoidal Profile',
        'Gauge': '35 Gauge (approx. 0.25mm thickness)',
        'Price': '600 ETB / meter',
        'Application': 'Temporary Roofing, Boundary Hoardings, Partitions',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    // ==============================================================
    // 2. CORRUGATED IRON SHEET (CIS) - STANDARD GALVANIZED (/pcs)
    // Brands: Adama, Arti, Kaliti, Feres, Peacock, Tila
    // ==============================================================
    // --- 28 Gauge (Adama 1850, Arti 1880, Kaliti 1800) ---
    const Product(
      id: 'p-cis-28-arti',
      nameEn: 'Corrugated Iron Sheet (CIS) 28 Gauge - Arti',
      nameAm: 'የጣሪያ ቆርቆሮ 28 ጌጅ - አርቲ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1880.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.9,
      reviewCount: 88,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Genuine Arti factory heavy-gauge 28 corrugated galvanized iron sheet. Renowned for superior zinc coating durability and uniform wave corrugation. 1,880 ETB per piece.',
      descriptionAm:
          'የአርቲ ፋብሪካ ባለ 28 ጌጅ ወፍራም የገሊላ ቫናይዝድ የጣሪያ ቆርቆሮ። ከፍተኛ ዝገት መከላከያና የረጅም አመት አገልግሎት ያለው፤ በ1,880 ብር በቁራጭ።',
      specs: {
        'Brand / Manufacturer': 'Arti Steel',
        'Gauge': '28 Gauge (Heavy Duty)',
        'Profile': 'Standard Sinusoidal Wave CIS',
        'Price': '1,880 ETB / pcs',
        'Zinc Coating': 'Hot-Dip Galvanized Z120',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-28-adama',
      nameEn: 'Corrugated Iron Sheet (CIS) 28 Gauge - Adama',
      nameAm: 'የጣሪያ ቆርቆሮ 28 ጌጅ - አዳማ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1850.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.9,
      reviewCount: 96,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'High-quality Adama Steel 28 gauge galvanized corrugated sheet. Consistent thickness and robust weather durability. 1,850 ETB per piece.',
      descriptionAm:
          'የአዳማ ስቲል ጥራት ያለው ባለ 28 ጌጅ የኮሩጌት የጣሪያ ቆርቆሮ፤ በአስተማማኝ ውፍረትና ጥራት በ1,850 ብር በቁራጭ።',
      specs: {
        'Brand / Manufacturer': 'Adama Steel',
        'Gauge': '28 Gauge (Heavy Duty)',
        'Price': '1,850 ETB / pcs',
        'Coating': 'Galvanized Hot-Dip',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-28-kaliti',
      nameEn: 'Corrugated Iron Sheet (CIS) 28 Gauge - Kaliti',
      nameAm: 'የጣሪያ ቆርቆሮ 28 ጌጅ - ቃሊቲ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1800.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.8,
      reviewCount: 110,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Standard 28 gauge galvanized corrugated iron sheet from Kaliti Metal Products. Dependable local standard for residential and warehouse roofing. 1,800 ETB per piece.',
      descriptionAm:
          'የቃሊቲ ሜታል ፋብሪካ ባለ 28 ጌጅ የኮሩጌት የጣሪያ ቆርቆሮ፤ በ1,800 ብር በቁራጭ።',
      specs: {
        'Brand / Manufacturer': 'Kaliti Metal Products',
        'Gauge': '28 Gauge',
        'Price': '1,800 ETB / pcs',
        'Profile': 'Standard Sinusoidal Wave',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),

    // --- 30 Gauge (Adama 1550, Arti 1480, Kaliti 1450) ---
    const Product(
      id: 'p-cis-30-adama',
      nameEn: 'Corrugated Iron Sheet (CIS) 30 Gauge - Adama',
      nameAm: 'የጣሪያ ቆርቆሮ 30 ጌጅ - አዳማ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1550.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.8,
      reviewCount: 74,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Adama Steel 30 gauge corrugated iron sheet. Excellent balance of strength and economy for residential construction. 1,550 ETB per piece.',
      descriptionAm:
          'የአዳማ ባለ 30 ጌጅ የጣሪያ ቆርቆሮ፤ ለመኖሪያ ቤት ግንባታ ተመራጭ በ1,550 ብር በቁራጭ።',
      specs: {
        'Brand': 'Adama Steel',
        'Gauge': '30 Gauge',
        'Price': '1,550 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-30-arti',
      nameEn: 'Corrugated Iron Sheet (CIS) 30 Gauge - Arti',
      nameAm: 'የጣሪያ ቆርቆሮ 30 ጌጅ - አርቲ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1480.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.8,
      reviewCount: 65,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Arti Steel 30 gauge galvanized corrugated sheet. 1,480 ETB per piece.',
      descriptionAm:
          'የአርቲ ስቲል ባለ 30 ጌጅ የኮሩጌት ቆርቆሮ፤ በ1,480 ብር በቁራጭ።',
      specs: {
        'Brand': 'Arti Steel',
        'Gauge': '30 Gauge',
        'Price': '1,480 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-30-kaliti',
      nameEn: 'Corrugated Iron Sheet (CIS) 30 Gauge - Kaliti',
      nameAm: 'የጣሪያ ቆርቆሮ 30 ጌጅ - ቃሊቲ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1450.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.7,
      reviewCount: 82,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Kaliti 30 gauge galvanized corrugated sheet. 1,450 ETB per piece.',
      descriptionAm:
          'የቃሊቲ ባለ 30 ጌጅ የጣሪያ ቆርቆሮ፤ በ1,450 ብር በቁራጭ።',
      specs: {
        'Brand': 'Kaliti Metal Products',
        'Gauge': '30 Gauge',
        'Price': '1,450 ETB / pcs',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),

    // --- 32 Gauge (Adama 1250, Arti 1230, Kaliti 1200) ---
    const Product(
      id: 'p-cis-32-adama',
      nameEn: 'Corrugated Iron Sheet (CIS) 32 Gauge - Adama',
      nameAm: 'የጣሪያ ቆርቆሮ 32 ጌጅ - አዳማ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1250.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.7,
      reviewCount: 51,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Adama 32 gauge corrugated iron sheet for sheds, outbuildings, and residential roofs. 1,250 ETB per piece.',
      descriptionAm:
          'የአዳማ ባለ 32 ጌጅ የጣሪያ ቆርቆሮ፤ በ1,250 ብር በቁራጭ።',
      specs: {
        'Brand': 'Adama Steel',
        'Gauge': '32 Gauge',
        'Price': '1,250 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-32-arti',
      nameEn: 'Corrugated Iron Sheet (CIS) 32 Gauge - Arti',
      nameAm: 'የጣሪያ ቆርቆሮ 32 ጌጅ - አርቲ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1230.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.7,
      reviewCount: 46,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Arti 32 gauge galvanized corrugated iron sheet. 1,230 ETB per piece.',
      descriptionAm:
          'የአርቲ ባለ 32 ጌጅ የጣሪያ ቆርቆሮ፤ በ1,230 ብር በቁራጭ።',
      specs: {
        'Brand': 'Arti Steel',
        'Gauge': '32 Gauge',
        'Price': '1,230 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-32-kaliti',
      nameEn: 'Corrugated Iron Sheet (CIS) 32 Gauge - Kaliti',
      nameAm: 'የጣሪያ ቆርቆሮ 32 ጌጅ - ቃሊቲ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1200.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.7,
      reviewCount: 59,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Kaliti 32 gauge galvanized corrugated iron sheet. 1,200 ETB per piece.',
      descriptionAm:
          'የቃሊቲ ባለ 32 ጌጅ የጣሪያ ቆርቆሮ፤ በ1,200 ብር በቁራጭ።',
      specs: {
        'Brand': 'Kaliti Metal Products',
        'Gauge': '32 Gauge',
        'Price': '1,200 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    // --- 35 Gauge (Feres 800, Tila 650, Kaliti 700, Peacock 750) ---
    const Product(
      id: 'p-cis-35-feres',
      nameEn: 'Corrugated Iron Sheet (CIS) 35 Gauge - Feres',
      nameAm: 'የጣሪያ ቆርቆሮ 35 ጌጅ - ፈረስ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 800.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.6,
      reviewCount: 68,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Feres brand 35 gauge corrugated iron sheet. Popular for project fences, farm stores, and budget partitions. 800 ETB per piece.',
      descriptionAm:
          'የፈረስ ብራንድ ባለ 35 ጌጅ ቆርቆሮ፤ ለግንባታ አጥርና ለቀላል ስራዎች በ800 ብር በቁራጭ።',
      specs: {
        'Brand': 'Feres',
        'Gauge': '35 Gauge',
        'Price': '800 ETB / pcs',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-35-peacock',
      nameEn: 'Corrugated Iron Sheet (CIS) 35 Gauge - Peacock',
      nameAm: 'የጣሪያ ቆርቆሮ 35 ጌጅ - ፒኮክ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 750.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.6,
      reviewCount: 42,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Peacock brand 35 gauge corrugated iron sheet. 750 ETB per piece.',
      descriptionAm:
          'የፒኮክ ብራንድ ባለ 35 ጌጅ ቆርቆሮ፤ በ750 ብር በቁራጭ።',
      specs: {
        'Brand': 'Peacock',
        'Gauge': '35 Gauge',
        'Price': '750 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-35-kaliti',
      nameEn: 'Corrugated Iron Sheet (CIS) 35 Gauge - Kaliti',
      nameAm: 'የጣሪያ ቆርቆሮ 35 ጌጅ - ቃሊቲ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 700.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.6,
      reviewCount: 55,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Kaliti 35 gauge corrugated iron sheet. 700 ETB per piece.',
      descriptionAm:
          'የቃሊቲ ባለ 35 ጌጅ ቆርቆሮ፤ በ700 ብር በቁራጭ።',
      specs: {
        'Brand': 'Kaliti Metal Products',
        'Gauge': '35 Gauge',
        'Price': '700 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cis-35-tila',
      nameEn: 'Corrugated Iron Sheet (CIS) 35 Gauge - Tila',
      nameAm: 'የጣሪያ ቆርቆሮ 35 ጌጅ - ጥላ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 650.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.5,
      reviewCount: 39,
      imageUrl:
          'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Tila brand 35 gauge corrugated iron sheet. Budget-friendly site hoardings and temporary fencing. 650 ETB per piece.',
      descriptionAm:
          'የጥላ ብራንድ ባለ 35 ጌጅ ቆርቆሮ፤ ለግንባታ ሳይት አጥርና ጊዜያዊ መጠለያዎች በ650 ብር በቁራጭ።',
      specs: {
        'Brand': 'Tila',
        'Gauge': '35 Gauge',
        'Price': '650 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    // ==============================================================
    // 3. PRE-COATED CORRUGATED IRON SHEET (PRE COATED CIS) (/pcs)
    // 28g=2200, 30g=1600, 32g=1320, 35g=900
    // ==============================================================
    const Product(
      id: 'p-precis-28',
      nameEn: 'Pre-coated Corrugated Iron Sheet (CIS) - 28 Gauge',
      nameAm: 'ባለቀለም የጣሪያ ቆርቆሮ (CIS) - 28 ጌጅ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 2200.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.9,
      reviewCount: 92,
      imageUrl:
          'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1590496793929-36417d3117de?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Heavy 28 gauge color pre-coated corrugated iron sheet with baked-on architectural finish. High resistance to UV fading, rust, and heavy rains. 2,200 ETB per piece.',
      descriptionAm:
          'ወፍራም ባለ 28 ጌጅ ባለቀለም የጣሪያ ቆርቆሮ። ፀሐይንና ዝናብን የሚቋቋም የተጋገረ ቀለምና የዝገት መከላከያ ያለው፤ በ2,200 ብር በቁራጭ።',
      specs: {
        'Product Type': 'Pre-coated Corrugated Iron Sheet (CIS)',
        'Gauge': '28 Gauge (Heavy Duty)',
        'Price': '2,200 ETB / pcs',
        'Finish': 'Polyester Baked Color Coat',
        'Colors': 'Brick Red, Charcoal, Blue, Green',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-precis-30',
      nameEn: 'Pre-coated Corrugated Iron Sheet (CIS) - 30 Gauge',
      nameAm: 'ባለቀለም የጣሪያ ቆርቆሮ (CIS) - 30 ጌጅ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1600.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.8,
      reviewCount: 71,
      imageUrl:
          'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Standard 30 gauge pre-coated color corrugated iron sheet. Attractive aesthetic and long-term durability. 1,600 ETB per piece.',
      descriptionAm:
          'መካከለኛ ባለ 30 ጌጅ ባለቀለም የጣሪያ ቆርቆሮ፤ ውብ ገጽታና ጥንካሬ ያለው በ1,600 ብር በቁራጭ።',
      specs: {
        'Product Type': 'Pre-coated Corrugated Iron Sheet',
        'Gauge': '30 Gauge',
        'Price': '1,600 ETB / pcs',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-precis-32',
      nameEn: 'Pre-coated Corrugated Iron Sheet (CIS) - 32 Gauge',
      nameAm: 'ባለቀለም የጣሪያ ቆርቆሮ (CIS) - 32 ጌጅ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1320.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.7,
      reviewCount: 49,
      imageUrl:
          'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Economical 32 gauge color pre-coated corrugated iron sheet. 1,320 ETB per piece.',
      descriptionAm:
          'ተመጣጣኝ ባለ 32 ጌጅ ባለቀለም ቆርቆሮ፤ በ1,320 ብር በቁራጭ።',
      specs: {
        'Product Type': 'Pre-coated Corrugated Iron Sheet',
        'Gauge': '32 Gauge',
        'Price': '1,320 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-precis-35',
      nameEn: 'Pre-coated Corrugated Iron Sheet (CIS) - 35 Gauge',
      nameAm: 'ባለቀለም የጣሪያ ቆርቆሮ (CIS) - 35 ጌጅ',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 900.0,
      unitEn: 'Piece',
      unitAm: 'ፍሬ',
      rating: 4.6,
      reviewCount: 38,
      imageUrl:
          'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Lightweight 35 gauge pre-coated corrugated iron sheet. 900 ETB per piece.',
      descriptionAm:
          'ቀላል ባለ 35 ጌጅ ባለቀለም ቆርቆሮ፤ በ900 ብር በቁራጭ።',
      specs: {
        'Product Type': 'Pre-coated Corrugated Iron Sheet',
        'Gauge': '35 Gauge',
        'Price': '900 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    // ==========================================
    // 4. TILES / ROOFING TILES (/m2)
    // 28 gauge = 1350/m2
    // ==========================================
    const Product(
      id: 'p-tiles-28',
      nameEn: 'Roofing Tiles - 28 Gauge Metal Tile Sheet',
      nameAm: 'የጣሪያ ቆርቆሮ ታይልስ - 28 ጌጅ (ስቴፕ ታይል)',
      categoryId: 'roofing',
      categoryNameEn: 'Roofing Sheet',
      categoryNameAm: 'የጣሪያ ቆርቆሮ',
      priceEtb: 1350.0,
      unitEn: 'm²',
      unitAm: 'ካሬ ሜትር',
      rating: 4.9,
      reviewCount: 114,
      imageUrl:
          'https://images.unsplash.com/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Architectural metal roofing tiles pressed in genuine 28 gauge steel. Elegant Spanish/Roman tile step profile with premium multi-layer anti-rust primer and acrylic finish. 1,350 ETB per m².',
      descriptionAm:
          'ውብና ዘመናዊ ባለ 28 ጌጅ የጣሪያ ቆርቆሮ ታይልስ። ለቪላዎችና ለመኖሪያ ቤቶች ውብ የሸክላ ቅርጽ ገጽታ የሚሰጥ፤ በካሬ ሜትር 1,350 ብር።',
      specs: {
        'Profile': 'Architectural Step Tile Metal Sheet',
        'Gauge': '28 Gauge (Heavy Duty)',
        'Price': '1,350 ETB / m²',
        'Effective Coverage': 'Per Square Meter (m²)',
        'Finish': 'Multi-layer Baked Polymer Tile Finish',
        'Colors Available': 'Tile Terracotta Red, Charcoal Black, Forest Green',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),

    // ==============================================================
    // 5. STRUCTURAL STEEL OR ቱቦላሬ (HOLLOW SECTIONS)
    // 80*80 (3mm, 2.5mm, 2mm, 1.5mm)
    // 60*60 (3mm, 2.5mm, 2mm, 1.5mm, 1mm)
    // 70*50 (3mm, 2.5mm, 2mm, 1.5mm, 1mm)
    // 40*40 (3mm, 2.5mm, 2mm, 1.5mm, 1mm)
    // ==============================================================
    const Product(
      id: 'p-steel-tubo-80x80',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 80×80 mm (SHS)',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 80×80 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 4580.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.9,
      reviewCount: 92,
      imageUrl:
          'https://images.unsplash.com/photo-1503387762-592deb58ef4e?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1503387762-592deb58ef4e?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'High-strength 80×80mm square hollow section (SHS) tubolare structural steel. Engineered for primary columns, warehouse frames, and heavy load-bearing frameworks. Available in 3.0mm, 2.5mm, 2.0mm, and 1.5mm wall thicknesses (standard 6m length).',
      descriptionAm:
          'ከፍተኛ ጥንካሬ ያለው ባለ 80×80 ሚ.ሜ የካሬ ቱቦላሬ የመዋቅር ብረት። ለሕንፃና ለመጋዘን ምሰሶዎች፣ ለጣሪያ ትረስና ለመዋቅር ስራ የሚሆን፤ በ3ሚሜ፣ 2.5ሚሜ፣ 2ሚሜና 1.5ሚሜ ውፍረት ይገኛል።',
      specs: {
        'Profile': '80×80 mm Square Hollow Section (SHS / ቱቦላሬ)',
        'Available Thicknesses': '80*80*3mm, 80*80*2.5mm, 80*80*2mm, 80*80*1.5mm',
        'Standard Length': '6.0 Meters Standard',
        'Base Price (2.0mm)': '4,580 ETB / pcs',
        'Material Grade': 'EN 10219 S235JRH / S275J0H Structural Steel',
        'Application': 'Warehouse Columns, Heavy Trusses, Structural Framework',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-steel-tubo-80x80-3mm',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 80×80×3.0mm (Heavy Duty)',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 80×80×3.0 ሚ.ሜ (ወፍራም)',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 6680.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 5.0,
      reviewCount: 48,
      imageUrl:
          'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Heavy-wall 3.0mm thickness 80×80 square structural steel tube (ቱቦላሬ). Supreme torsional rigidity and axial load capacity for industrial columns and heavy spans. 6,680 ETB per 6m piece.',
      descriptionAm:
          'ወፍራም ባለ 3.0 ሚሜ የ80×80 ቱቦላሬ ብረት፤ ለከፍተኛ ክብደት ተሸካሚ ምሰሶዎች በ6,680 ብር በቁራጭ።',
      specs: {
        'Dimension': '80×80×3.0 mm',
        'Length': '6.0 Meters',
        'Price': '6,680 ETB / pcs',
        'Weight Approx': '~42 kg per piece',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-steel-tubo-80x80-25mm',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 80×80×2.5mm',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 80×80×2.5 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 5650.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.8,
      reviewCount: 37,
      imageUrl:
          'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Medium-heavy 2.5mm wall 80×80 square hollow section. 5,650 ETB per 6m piece.',
      descriptionAm:
          'ባለ 2.5 ሚሜ የ80×80 ቱቦላሬ ብረት፤ በ5,650 ብር በቁራጭ።',
      specs: {
        'Dimension': '80×80×2.5 mm',
        'Length': '6.0 Meters',
        'Price': '5,650 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    const Product(
      id: 'p-steel-tubo-60x60',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 60×60 mm (SHS)',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 60×60 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 3380.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.8,
      reviewCount: 76,
      imageUrl:
          'https://images.unsplash.com/photo-1503387762-592deb58ef4e?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1503387762-592deb58ef4e?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Versatile 60×60mm square hollow section structural steel tube (ቱቦላሬ). Widely used for gate framing, structural posts, space frames, and roof trusses. Available in 3.0mm, 2.5mm, 2.0mm, 1.5mm, and 1.0mm wall thicknesses.',
      descriptionAm:
          'ባለ 60×60 ሚ.ሜ የካሬ ቱቦላሬ የመዋቅር ብረት። ለጣሪያ ትረስ፣ ለበርና መስኮት፣ ለአጥርና ለአዕማድ ስራ የሚሆን፤ በ3ሚሜ፣ 2.5ሚሜ፣ 2ሚሜ፣ 1.5ሚሜና 1ሚሜ ውፍረት ይገኛል።',
      specs: {
        'Profile': '60×60 mm Square Hollow Section (SHS / ቱቦላሬ)',
        'Available Thicknesses': '60*60*3mm, 60*60*2.5mm, 60*60*2mm, 60*60*1.5mm, 60*60*1mm',
        'Standard Length': '6.0 Meters Standard',
        'Base Price (2.0mm)': '3,380 ETB / pcs',
        'Application': 'Roof Trusses, Heavy Gates, Posts, Mezzanines',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-steel-tubo-60x60-25mm',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 60×60×2.5mm',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 60×60×2.5 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 4150.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.8,
      reviewCount: 31,
      imageUrl:
          'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Heavy 2.5mm wall 60×60 square structural steel tube. 4,150 ETB per 6m piece.',
      descriptionAm:
          'ባለ 2.5 ሚሜ የ60×60 ቱቦላሬ ብረት፤ በ4,150 ብር በቁራጭ።',
      specs: {
        'Dimension': '60×60×2.5 mm',
        'Length': '6.0 Meters',
        'Price': '4,150 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    const Product(
      id: 'p-steel-tubo-70x50',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 70×50 mm (RHS)',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 70×50 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 3380.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.8,
      reviewCount: 58,
      imageUrl:
          'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Rectangular hollow section (RHS) 70×50mm structural steel tube (ቱቦላሬ). Prime choice for roof purlins, joists, and architectural steel door frames. Available in 3.0mm, 2.5mm, 2.0mm, 1.5mm, and 1.0mm thicknesses.',
      descriptionAm:
          'ባለ 70×50 ሚ.ሜ የሬክታንግል ቱቦላሬ የመዋቅር ብረት። ለጣሪያ ፐርሊን (Purlin)፣ ለማያያዣዎችና ለበር መዋቅር የሚሆን፤ በ3ሚሜ፣ 2.5ሚሜ፣ 2ሚሜ፣ 1.5ሚሜና 1ሚሜ ይገኛል።',
      specs: {
        'Profile': '70×50 mm Rectangular Hollow Section (RHS / ቱቦላሬ)',
        'Available Thicknesses': '70*50*3mm, 70*50*2.5mm, 70*50*2mm, 70*50*1.5mm, 70*50*1mm',
        'Standard Length': '6.0 Meters Standard',
        'Base Price (2.0mm)': '3,380 ETB / pcs',
        'Application': 'Roof Purlins, Joists, Heavy Framing',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-steel-tubo-70x50-15mm',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 70×50×1.5mm',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 70×50×1.5 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 2580.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.7,
      reviewCount: 34,
      imageUrl:
          'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Popular 1.5mm wall 70×50 rectangular tube for roof purlins and light trusses. 2,580 ETB per 6m piece.',
      descriptionAm:
          'ባለ 1.5 ሚሜ የ70×50 ቱቦላሬ ብረት፤ ለጣሪያ ፐርሊን በ2,580 ብር በቁራጭ።',
      specs: {
        'Dimension': '70×50×1.5 mm',
        'Length': '6.0 Meters',
        'Price': '2,580 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    const Product(
      id: 'p-steel-tubo-40x40',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 40×40 mm (SHS)',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 40×40 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 2200.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.8,
      reviewCount: 84,
      imageUrl:
          'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Multi-purpose 40×40mm square hollow section structural steel tube (ቱቦላሬ). Essential for handrails, window grills, partition frames, trusses, and gates. Available in 3.0mm, 2.5mm, 2.0mm, 1.5mm, and 1.0mm wall thicknesses.',
      descriptionAm:
          'ተፈላጊው ባለ 40×40 ሚ.ሜ የካሬ ቱቦላሬ ብረት። ለእጅ መደገፊያ፣ ለመስኮት ግሪል፣ ለበርና ለጣሪያ ትረስ ስራ የሚሆን፤ በ3ሚሜ፣ 2.5ሚሜ፣ 2ሚሜ፣ 1.5ሚሜና 1ሚሜ ውፍረት ይገኛል።',
      specs: {
        'Profile': '40×40 mm Square Hollow Section (SHS / ቱቦላሬ)',
        'Available Thicknesses': '40*40*3mm, 40*40*2.5mm, 40*40*2mm, 40*40*1.5mm, 40*40*1mm',
        'Standard Length': '6.0 Meters Standard',
        'Base Price (2.0mm)': '2,200 ETB / pcs',
        'Application': 'Window Grills, Railings, Partitions, Light Trusses',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-steel-tubo-40x40-15mm',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 40×40×1.5mm',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 40×40×1.5 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 1680.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.8,
      reviewCount: 45,
      imageUrl:
          'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Standard 1.5mm wall 40×40 square tube. Ideal balance of weight and workability for metal fabrication. 1,680 ETB per 6m piece.',
      descriptionAm:
          'ባለ 1.5 ሚሜ የ40×40 ቱቦላሬ ብረት፤ ለብረታ ብረት ስራዎች በ1,680 ብር በቁራጭ።',
      specs: {
        'Dimension': '40×40×1.5 mm',
        'Length': '6.0 Meters',
        'Price': '1,680 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-steel-tubo-40x40-1mm',
      nameEn: 'Structural Steel Tube (ቱቦላሬ) 40×40×1.0mm',
      nameAm: 'የመዋቅር ብረት ቱቦላሬ 40×40×1.0 ሚ.ሜ',
      categoryId: 'structural-steel',
      categoryNameEn: 'Structural Steel',
      categoryNameAm: 'የመዋቅር ብረት',
      priceEtb: 1150.0,
      unitEn: 'Piece (6m length)',
      unitAm: 'ፍሬ (ባለ 6 ሜትር)',
      rating: 4.6,
      reviewCount: 29,
      imageUrl:
          'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1541971875076-8f970d573be6?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Economical 1.0mm wall 40×40 square tube for lightweight partitions, ceiling frames, and decorative grilles. 1,150 ETB per 6m piece.',
      descriptionAm:
          'ቀላል ባለ 1.0 ሚሜ የ40×40 ቱቦላሬ ብረት፤ ለቀላል ስራዎች በ1,150 ብር በቁራጭ።',
      specs: {
        'Dimension': '40×40×1.0 mm',
        'Length': '6.0 Meters',
        'Price': '1,150 ETB / pcs',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    // ==============================================================
    // 6. REBAR OR ፌሮ (REINFORCEMENT STEEL)
    // Brands: Abyssinia, Habesha, AMG, Turk
    // Diameters: #8, #10, #12, #16, #20, #24
    // ==============================================================
    const Product(
      id: 'p-rebar-8',
      nameEn: 'Reinforcement Steel (Rebar / ፌሮ) #8 (Ø 8mm)',
      nameAm: 'የአርማታ ብረት (ፌሮ) ቁጥር 8 (ባለ 8 ሚ.ሜ)',
      categoryId: 'rebar',
      categoryNameEn: 'Reinforcement Steel (Rebar)',
      categoryNameAm: 'የአርማታ ብረት',
      priceEtb: 148000.0,
      unitEn: 'Ton (Approx. 211 bars of 12m)',
      unitAm: 'ቶን (በግምት 211 ባለ 12 ሜትር ብረት)',
      rating: 4.8,
      reviewCount: 78,
      imageUrl:
          'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1590381105924-c72589b9ef3f?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'High-yield deformed ribbed rebar #8 (8mm diameter, Grade 60). Essential for beam stirrups, column ties, lintels, and slab meshes. Certified under ECAE standards from leading mills: Abyssinia, Habesha, AMG, and Turk.',
      descriptionAm:
          'ደረጃውን የጠበቀ የባለ 8 ሚ.ሜ (#8) የአርማታ ፌሮ ብረት (Grade 60)። ለቀለበት (Stirrups) እና ለሊንቴል ስራ ተመራጭ፤ ከአቢሲኒያ፣ ሐበሻ፣ ኤኤምጂ እና ቱርክ ፋብሪካዎች የቀረበ።',
      specs: {
        'Size / Diameter': '#8 (Nominal Ø 8 mm)',
        'Available Brands': 'Abyssinia, Habesha, AMG, Turk',
        'Standard': 'ASTM A615 / ES ISO 6935-2 Grade 60',
        'Bar Length': '12.0 Meters Standard',
        'Yield Strength': '≥ 420 N/mm²',
        'Bars per Ton': 'Approx. 211 bars of 12m',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-rebar-10',
      nameEn: 'Reinforcement Steel (Rebar / ፌሮ) #10 (Ø 10mm)',
      nameAm: 'የአርማታ ብረት (ፌሮ) ቁጥር 10 (ባለ 10 ሚ.ሜ)',
      categoryId: 'rebar',
      categoryNameEn: 'Reinforcement Steel (Rebar)',
      categoryNameAm: 'የአርማታ ብረት',
      priceEtb: 146000.0,
      unitEn: 'Ton (Approx. 135 bars of 12m)',
      unitAm: 'ቶን (በግምት 135 ባለ 12 ሜትር ብረት)',
      rating: 4.8,
      reviewCount: 86,
      imageUrl:
          'https://images.unsplash.com/photo-1590381105924-c72589b9ef3f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590381105924-c72589b9ef3f?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Grade 60 high-tensile deformed rebar #10 (10mm diameter) for floor slabs, beam reinforcement, and retaining walls. Available from Abyssinia, Habesha, AMG, and Turk.',
      descriptionAm:
          'ባለ 10 ሚ.ሜ (#10) የአርማታ ፌሮ ብረት፤ ለሰሌዳ (Slab) እና ለግንባታ ማጠናከሪያ ከአቢሲኒያ፣ ሐበሻ፣ ኤኤምጂ እና ቱርክ ፋብሪካዎች።',
      specs: {
        'Size / Diameter': '#10 (Nominal Ø 10 mm)',
        'Available Brands': 'Abyssinia, Habesha, AMG, Turk',
        'Standard': 'ASTM A615 / ES ISO 6935-2 Grade 60',
        'Bar Length': '12.0 Meters Standard',
        'Bars per Ton': 'Approx. 135 bars of 12m',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-rebar-12',
      nameEn: 'Reinforcement Steel (Rebar / ፌሮ) #12 (Ø 12mm)',
      nameAm: 'የአርማታ ብረት (ፌሮ) ቁጥር 12 (ባለ 12 ሚ.ሜ)',
      categoryId: 'rebar',
      categoryNameEn: 'Reinforcement Steel (Rebar)',
      categoryNameAm: 'የአርማታ ብረት',
      priceEtb: 144000.0,
      unitEn: 'Ton (Approx. 94 bars of 12m)',
      unitAm: 'ቶን (በግምት 94 ባለ 12 ሜትር ብረት)',
      rating: 4.9,
      reviewCount: 112,
      imageUrl:
          'https://images.unsplash.com/photo-1590381105924-c72589b9ef3f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590381105924-c72589b9ef3f?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Primary structural reinforcement rebar #12 (12mm diameter, Grade 60) for suspended slabs, ground beams, and shear walls. Available from Abyssinia, Habesha, AMG, and Turk.',
      descriptionAm:
          'ባለ 12 ሚ.ሜ (#12) የአርማታ ፌሮ ብረት፤ ለሰሌዳ፣ ለቢምና ለመሰረት ስራዎች ከአቢሲኒያ፣ ሐበሻ፣ ኤኤምጂና ቱርክ ፋብሪካዎች የቀረበ።',
      specs: {
        'Size / Diameter': '#12 (Nominal Ø 12 mm)',
        'Available Brands': 'Abyssinia, Habesha, AMG, Turk',
        'Standard': 'ASTM A615 / ES ISO 6935-2 Grade 60',
        'Bar Length': '12.0 Meters Standard',
        'Bars per Ton': 'Approx. 94 bars of 12m',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-rebar-16',
      nameEn: 'Reinforcement Steel (Rebar / ፌሮ) #16 (Ø 16mm)',
      nameAm: 'የአርማታ ብረት (ፌሮ) ቁጥር 16 (ባለ 16 ሚ.ሜ)',
      categoryId: 'rebar',
      categoryNameEn: 'Reinforcement Steel (Rebar)',
      categoryNameAm: 'የአርማታ ብረት',
      priceEtb: 142000.0,
      unitEn: 'Ton (Approx. 53 bars of 12m)',
      unitAm: 'ቶን (በግምት 53 ባለ 12 ሜትር ብረት)',
      rating: 4.9,
      reviewCount: 146,
      imageUrl:
          'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1590381105924-c72589b9ef3f?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1535732820275-9ffd998cac22?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Heavy-duty hot-rolled ribbed rebar #16 (16mm diameter, Grade 60) designed for building columns, foundation footings, and bridge structures. Available from Abyssinia, Habesha, AMG, and Turk.',
      descriptionAm:
          'ለከፍተኛ ሕንፃዎች አምዶች፣ ለመሰረትና ለከባድ መዋቅር የተመረተ የባለ 16 ሚ.ሜ (#16) ፌሮ ብረት፤ ከአቢሲኒያ፣ ሐበሻ፣ ኤኤምጂ እና ቱርክ ፋብሪካዎች የተረጋገጠ ጥራት።',
      specs: {
        'Size / Diameter': '#16 (Nominal Ø 16 mm)',
        'Available Brands': 'Abyssinia, Habesha, AMG, Turk',
        'Standard': 'ASTM A615 / ES ISO 6935-2 Grade 60',
        'Bar Length': '12.0 Meters Standard',
        'Yield Strength': '≥ 420 N/mm²',
        'Tensile Strength': '≥ 620 N/mm²',
        'Bars per Ton': 'Approx. 53 bars of 12m',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-rebar-20',
      nameEn: 'Reinforcement Steel (Rebar / ፌሮ) #20 (Ø 20mm)',
      nameAm: 'የአርማታ ብረት (ፌሮ) ቁጥር 20 (ባለ 20 ሚ.ሜ)',
      categoryId: 'rebar',
      categoryNameEn: 'Reinforcement Steel (Rebar)',
      categoryNameAm: 'የአርማታ ብረት',
      priceEtb: 143000.0,
      unitEn: 'Ton (Approx. 34 bars of 12m)',
      unitAm: 'ቶን (በግምት 34 ባለ 12 ሜትር ብረት)',
      rating: 4.9,
      reviewCount: 68,
      imageUrl:
          'https://images.unsplash.com/photo-1535732820275-9ffd998cac22?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1535732820275-9ffd998cac22?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Extra-heavy deformed rebar #20 (20mm diameter, Grade 60) for heavy structural caissons, bridge abutments, and skyscraper columns. Available from Abyssinia, Habesha, AMG, and Turk.',
      descriptionAm:
          'ለግዙፍ ሕንፃዎች ዋና አምዶች፣ ድልድዮችና ጥልቅ መሰረቶች የሚሆን ወፍራም ባለ 20 ሚ.ሜ (#20) የአርማታ ፌሮ ብረት።',
      specs: {
        'Size / Diameter': '#20 (Nominal Ø 20 mm)',
        'Available Brands': 'Abyssinia, Habesha, AMG, Turk',
        'Standard': 'ASTM A615 Grade 60',
        'Bar Length': '12.0 Meters Standard',
        'Bars per Ton': 'Approx. 34 bars of 12m',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-rebar-24',
      nameEn: 'Reinforcement Steel (Rebar / ፌሮ) #24 (Ø 24mm)',
      nameAm: 'የአርማታ ብረት (ፌሮ) ቁጥር 24 (ባለ 24 ሚ.ሜ)',
      categoryId: 'rebar',
      categoryNameEn: 'Reinforcement Steel (Rebar)',
      categoryNameAm: 'የአርማታ ብረት',
      priceEtb: 145000.0,
      unitEn: 'Ton (Approx. 23 bars of 12m)',
      unitAm: 'ቶን (በግምት 23 ባለ 12 ሜትር ብረት)',
      rating: 4.9,
      reviewCount: 42,
      imageUrl:
          'https://images.unsplash.com/photo-1535732820275-9ffd998cac22?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1535732820275-9ffd998cac22?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Maximum-strength structural rebar #24 (24mm diameter, Grade 60) for deep civil foundations, dams, and skyscraper core columns. Available from Abyssinia, Habesha, AMG, and Turk.',
      descriptionAm:
          'ለከፍተኛ የኢንፍራስትራክቸር ስራዎችና ለግዙፍ ሕንፃዎች የተመረተ ከፍተኛ ጥንካሬ ያለው ባለ 24 ሚ.ሜ (#24) ፌሮ ብረት።',
      specs: {
        'Size / Diameter': '#24 (Nominal Ø 24 mm)',
        'Available Brands': 'Abyssinia, Habesha, AMG, Turk',
        'Standard': 'ASTM A615 Grade 60',
        'Bar Length': '12.0 Meters Standard',
        'Bars per Ton': 'Approx. 23 bars of 12m',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),

    // ==============================================================
    // 7. CEMENT (ሲሚንቶ)
    // Brands: Dangote, Habesha, National, Ethio, Mugher, Lemi
    // ==============================================================
    const Product(
      id: 'p-cement-dangote',
      nameEn: 'Dangote Cement (OPC 42.5R / PPC 32.5N)',
      nameAm: 'ዳንጎቴ ሲሚንቶ (OPC 42.5R / PPC 32.5N)',
      categoryId: 'cement',
      categoryNameEn: 'Cement',
      categoryNameAm: 'ሲሚንቶ',
      priceEtb: 1850.0,
      unitEn: 'Quintal (50kg bag)',
      unitAm: 'ኩንታል (ባለ 50 ኪ.ግ)',
      rating: 4.9,
      reviewCount: 165,
      imageUrl:
          'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Dangote 42.5R high-early-strength Portland cement formulated for multi-story concrete structures, structural columns, foundation footings, and civil engineering works. Premium rapid curing complying with ES EN 197-1.',
      descriptionAm:
          'የዳንጎቴ ከፍተኛ ጥንካሬ ያለው ኦፒሲ 42.5R እና ፒፒሲ ሲሚንቶ። ለከፍተኛ ሕንፃዎች፣ ለመሰረትና ለአምዶች ስራ ፈጣን የማድረቅ አቅምና አስተማማኝ የመሸከም አቅም ያለው።',
      specs: {
        'Brand': 'Dangote Cement Ethiopia',
        'Grade': 'ES EN 197-1 CEM I 42.5R / CEM II 32.5N',
        'Packaging': '50 kg Tear-Resistant Kraft Paper Sack',
        'Compressive Strength (28-day)': '≥ 52.5 MPa',
        'Factory Dispatch': 'Direct Factory Trailer Drops to Site',
      },
      isFeatured: true,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-cement-mugher',
      nameEn: 'Mugher Cement (OPC 42.5R / PPC 32.5N)',
      nameAm: 'ሙገር ሲሚንቶ (OPC 42.5R / PPC 32.5N)',
      categoryId: 'cement',
      categoryNameEn: 'Cement',
      categoryNameAm: 'ሲሚንቶ',
      priceEtb: 1750.0,
      unitEn: 'Quintal (50kg bag)',
      unitAm: 'ኩንታል (ባለ 50 ኪ.ግ)',
      rating: 4.8,
      reviewCount: 118,
      imageUrl:
          'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Mugher Cement Enterprise Portland cement trusted in national landmark infrastructure, dams, bridges, and high-load civil works.',
      descriptionAm:
          'የሙገር ሲሚንቶ ኢንተርፕራይዝ የታመነ የኦፒሲና ፒፒሲ ሲሚንቶ፤ ለድልድዮች፣ ለግድቦችና ለከፍተኛ መዋቅራዊ ግንባታዎች።',
      specs: {
        'Brand': 'Mugher Cement Enterprise',
        'Grade': 'CEM I 42.5R / CEM II 32.5N',
        'Weight': '50 kg per sack',
        'Standard': 'ES EN 197-1',
      },
      isFeatured: true,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cement-national',
      nameEn: 'National Cement (OPC / PPC)',
      nameAm: 'ናሽናል ሲሚንቶ (OPC / PPC)',
      categoryId: 'cement',
      categoryNameEn: 'Cement',
      categoryNameAm: 'ሲሚንቶ',
      priceEtb: 1720.0,
      unitEn: 'Quintal (50kg bag)',
      unitAm: 'ኩንታል (ባለ 50 ኪ.ግ)',
      rating: 4.8,
      reviewCount: 95,
      imageUrl:
          'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'National Cement S.C. reliable quality cement for structural casting, commercial blocks, and residential construction.',
      descriptionAm:
          'የናሽናል ሲሚንቶ አ.ማ. ጥራት ያለው ኦፒሲ እና ፒፒሲ ሲሚንቶ፤ ለኮንክሪት ስራና ለጠቅላላ ግንባታ።',
      specs: {
        'Brand': 'National Cement S.C.',
        'Grade': 'CEM II 32.5N / CEM I 42.5R',
        'Weight': '50 kg per sack',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cement-habesha',
      nameEn: 'Habesha Cement (OPC / PPC)',
      nameAm: 'ሀበሻ ሲሚንቶ (OPC / PPC)',
      categoryId: 'cement',
      categoryNameEn: 'Cement',
      categoryNameAm: 'ሲሚንቶ',
      priceEtb: 1700.0,
      unitEn: 'Quintal (50kg bag)',
      unitAm: 'ኩንታል (ባለ 50 ኪ.ግ)',
      rating: 4.8,
      reviewCount: 104,
      imageUrl:
          'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Habesha Cement S.C. high-workability Portland cement formulated for columns, slabs, masonry block-laying, and plastering.',
      descriptionAm:
          'የሀበሻ ሲሚንቶ አ.ማ. ደረጃውን የጠበቀ ሲሚንቶ፤ ለኮንክሪት፣ ለብሎኬት ማያያዣና ለልስን ስራዎች።',
      specs: {
        'Brand': 'Habesha Cement S.C.',
        'Grade': 'CEM II/B-P 32.5R / CEM I 42.5N',
        'Weight': '50 kg per sack',
      },
      isFeatured: false,
      isPopular: true,
      inStock: true,
    ),
    const Product(
      id: 'p-cement-ethio',
      nameEn: 'Ethio Cement (PPC / OPC)',
      nameAm: 'ኢትዮ ሲሚንቶ (PPC / OPC)',
      categoryId: 'cement',
      categoryNameEn: 'Cement',
      categoryNameAm: 'ሲሚንቶ',
      priceEtb: 1680.0,
      unitEn: 'Quintal (50kg bag)',
      unitAm: 'ኩንታል (ባለ 50 ኪ.ግ)',
      rating: 4.7,
      reviewCount: 79,
      imageUrl:
          'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1590069261209-f8e9b8642343?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Ethio Cement high-durability Pozzolana cement ideal for mortar, block laying, floor screeds, and general construction.',
      descriptionAm:
          'የኢትዮ ሲሚንቶ ፒፒሲ እና ኦፒሲ ሲሚንቶ፤ ለግንብ ስራ፣ ለመርገፍና ለጠቅላላ ኮንክሪት ስራ።',
      specs: {
        'Brand': 'Ethio Cement',
        'Grade': 'PPC 32.5N / OPC 42.5',
        'Weight': '50 kg per sack',
      },
      isFeatured: false,
      isPopular: false,
      inStock: true,
    ),
    const Product(
      id: 'p-cement-lemi',
      nameEn: 'Lemi Cement (OPC / PPC)',
      nameAm: 'ለሚ ሲሚንቶ (OPC / PPC)',
      categoryId: 'cement',
      categoryNameEn: 'Cement',
      categoryNameAm: 'ሲሚንቶ',
      priceEtb: 1650.0,
      unitEn: 'Quintal (50kg bag)',
      unitAm: 'ኩንታል (ባለ 50 ኪ.ግ)',
      rating: 4.8,
      reviewCount: 88,
      imageUrl:
          'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      gallery: [
        'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?auto=format&fit=crop&w=800&q=80',
      ],
      descriptionEn:
          'Lemi National Cement Industrial Complex modern high-capacity cement with superior setting times and consistent strength.',
      descriptionAm:
          'የለሚ ናሽናል ሲሚንቶ ግዙፍ ፋብሪካ ዘመናዊ ሲሚንቶ፤ ፈጣን የመያዝ ጥንካሬና አስተማማኝ አቅርቦት ያለው።',
      specs: {
        'Brand': 'Lemi National Cement Industrial Complex',
        'Grade': 'CEM I 42.5 / CEM II 32.5',
        'Weight': '50 kg per sack',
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
