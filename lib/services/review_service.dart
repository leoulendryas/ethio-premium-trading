import '../models/review.dart';

class ReviewService {
  ReviewService._();

  static final List<Review> _reviews = [
    Review(
      id: 'rev-ovid-const',
      productId: 'p-cement-dangote',
      authorName: 'Eng. Dawit Tadesse',
      companyOrRole: 'Ovid Construction · Lead Project Director',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 3)),
      commentEn:
          'Ovid Construction relies on uncompromising speed and material consistency across our large-scale residential and commercial developments. Ethio Premium Trading supplies full trailer batches of Dangote 42.5R cement and rebar directly to our batching yards on schedule at 5:30 AM without fail.',
      commentAm:
          'ኦቪድ ኮንስትራክሽን (Ovid Construction) ለሚያከናውናቸው ግዙፍ የመኖሪያና የንግድ ህንፃ ፕሮጀክቶች አስተማማኝና ጥራት ያለው ግብዓት ወሳኝ ነው። ኢትዮ ፕሪሚየም ትሬዲንግ የዳንጎቴ 42.5R ሲሚንቶና ፌሮ ብረትን በሰዓቱ ያለምንም መዘግየት ወደ ባቺንግ ሳይታችን ያደርሳል።',
    ),
    Review(
      id: 'rev-ovid-tin-nail',
      productId: 'p-steel-tubo-80x80',
      authorName: 'Ato Elias Bekele',
      companyOrRole: 'Ovid Tin and Nail Manufacturing · Plant Operations Head',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 6)),
      commentEn:
          'At Ovid Tin and Nail Manufacturing, precision tolerance and verified raw steel chemical composition are non-negotiable for our fabrication lines. Ethio Premium Trading delivers certified heavy-gauge profiles, structural tubes, and coils with flawless consistency.',
      commentAm:
          'በኦቪድ ቆርቆሮና ሚስማር ማምረቻ (Ovid Tin & Nail Manufacturing) የማምረቻ መስመሮቻችን ትክክለኛ ውፍረትና ጥራት ባላቸው የብረት ጥሬ እቃዎች ላይ የተመሰረቱ ናቸው። ኢትዮ ፕሪሚየም ሁልጊዜም የተሟላ የጥራት ማረጋገጫ ያላቸውን የብረት ምርቶች በታማኝነት ያቀርብልናል።',
    ),
    Review(
      id: 'rev-tracon',
      productId: 'p-rebar-16',
      authorName: 'Eng. Nahom Getachew',
      companyOrRole: 'Tracon Real Estate · Chief Structural Engineer',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 10)),
      commentEn:
          'For Tracon Real Estate luxury residential towers, structural safety is our hallmark. Ethio Premium’s ASTM Grade 60 deformation ribs on #16 and #20 rebar consistently exceed ECAE yield strength standards on our mandatory lab crush and tensile tests.',
      commentAm:
          'ለትራኮን ሪልስቴት (Tracon Real Estate) የቅንጦት አፓርታማ ህንፃዎች ግንባታ የመዋቅር ጥራት ቅድሚያ የሚሰጠው ጉዳይ ነው። የኢትዮ ፕሪሚየም ግሬድ 60 የፌሮ ብረት በላብራቶሪ የመሳብና የመሸከም ጥንካሬ ምርመራ ከፍተኛ የጥራት ደረጃ አስመዝግቧል።',
    ),
    Review(
      id: 'rev-beaeka',
      productId: 'p-cement-mugher',
      authorName: 'Ato Yared Hailu',
      companyOrRole: 'Beaeka Trading · Supply Chain & Procurement Director',
      rating: 4.9,
      date: DateTime.now().subtract(const Duration(days: 14)),
      commentEn:
          'Managing nationwide commercial infrastructure demands a materials partner capable of bulk dispatch on short notice. Beaeka Trading highly values Ethio Premium’s institutional pricing transparency, verified billing, and seamless multi-axle freight coordination.',
      commentAm:
          'ቤአካ ትሬዲንግ (Beaeka Trading) ለመላው ሀገሪቱ የመሰረተ ልማት ፕሮጀክቶች ግብዓት ሲያቀርብ እንደ ኢትዮ ፕሪሚየም ያለ አስተማማኝ አጋር ያስፈልገዋል። ተወዳዳሪ የጅምላ ዋጋ እና ፈጣን የከባድ መኪና ጭነት ማስተባበር አገልግሎታቸው የሚደነቅ ነው።',
    ),
    Review(
      id: 'rev-sambek',
      productId: 'p-roof-ega-28',
      authorName: 'Sara Worku',
      companyOrRole: 'SAMBEK Real Estate · Senior Project Manager',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 18)),
      commentEn:
          'SAMBEK Real Estate selected Ethio Premium Trading for roofing and structural steel across our villa and mixed-use complexes. The 28-gauge EGA sheets exhibited genuine micron coating thickness with zero shade variations across three separate delivery phases.',
      commentAm:
          'ሳምቤክ ሪልስቴት (SAMBEK Real Estate) ለመኖሪያ ቪላዎችና የንግድ ህንፃዎች ፕሮጀክቶቹ የጣሪያ ቆርቆሮና ብረት ከኢትዮ ፕሪሚየም ያዛል። የባለ 28 ጌጅ የኢጂኤ (EGA) ቆርቆሮዎቹ ትክክለኛ ውፍረትና ዘላቂ የቀለም ጥራት ያላቸው ሆነው አግኝተናቸዋል።',
    ),
    Review(
      id: 'rev-eny',
      productId: 'p-steel-tubo-60x60',
      authorName: 'Eng. Binyam Solomon',
      companyOrRole: 'ENY Real Estate · Construction Division Manager',
      rating: 4.9,
      date: DateTime.now().subtract(const Duration(days: 22)),
      commentEn:
          'ENY Real Estate ordered extensive tonnage of SHS & RHS structural tubolare profiles for atrium roofing and cantilever framing. Exact wall thicknesses, mill test documentation, and zero weld seam flaws make Ethio Premium our first-choice supplier.',
      commentAm:
          'ኢኤንዋይ ሪልስቴት (ENY Real Estate) ለህንፃዎቻችን የካኖፒና የብረት መዋቅር ስራዎች ያዘዛቸው ቱቦላሬዎች ትክክለኛ የብረት ውፍረት ያላቸውና ለመገጣጠም እጅግ አመቺ ሆነው አግኝተናቸዋል። ታማኝነታቸውን በተግባር አሳይተውናል።',
    ),
    Review(
      id: 'rev-obm',
      productId: 'p-rebar-20',
      authorName: 'Eng. Alazar Kassaye',
      companyOrRole: 'OBM Construction · General Contractor (GC-1) Project Lead',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 26)),
      commentEn:
          'As a Class-1 General Contractor managing critical civil infrastructure, tight deadlines leave no room for delivery bottlenecks. OBM Construction depends on Ethio Premium Trading for certified 12-meter high-yield rebar and cement shipped directly to job sites.',
      commentAm:
          'ኦቢኤም ኮንስትራክሽን (OBM Construction Share Co. - GC-1) የተያዘለትን የጊዜ ሰሌዳ ጠብቆ ለማጠናቀቅ ፈጣን አቅርቦት ወሳኝ ነው። ኢትዮ ፕሪሚየም 12 ሜትር ሙሉ የፌሮ ብረትና ሲሚንቶ ሳይዘገይ በቀጥታ ወደ ግንባታ ሳይታችን ያደርሳል።',
    ),
    Review(
      id: 'rev-dezacon',
      productId: 'p-cement-national',
      authorName: 'Ato Meron Tesfaye',
      companyOrRole: 'Dezacon Construction · Procurement & Site Supervisor',
      rating: 4.9,
      date: DateTime.now().subtract(const Duration(days: 30)),
      commentEn:
          'Dezacon Construction values Ethio Premium Trading’s professional customer support, automated bank payment verification via Verify.ET, and guaranteed supply continuity even during nationwide market shortages. Truly unmatched in Ethiopia.',
      commentAm:
          'ዲዛኮን ኮንስትራክሽን (Dezacon Construction) የኢትዮ ፕሪሚየምን የደንበኞች አገልግሎት፣ በVerify.ET በኩል የሚፈጸም ፈጣን የባንክ ክፍያ ማረጋገጫና በገበያ እጥረት ወቅት እንኳን ሳይቆራረጥ የሚቀርብ አቅርቦት በእጅጉ ያደንቃል።',
    ),
  ];

  static List<Review> getReviewsForProduct(String productId) {
    return _reviews.where((r) => r.productId == productId).toList();
  }

  /// Returns all 8 premier featured contractor & client testimonials
  static List<Review> getFeaturedTestimonials() {
    return List.unmodifiable(_reviews);
  }

  static void addReview(Review review) {
    _reviews.insert(0, review);
  }
}
