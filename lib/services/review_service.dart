import '../models/review.dart';

class ReviewService {
  ReviewService._();

  static final List<Review> _reviews = [
    Review(
      id: 'rev-1',
      productId: 'p-cement-dangote',
      authorName: 'Eng. Dawit Kebede',
      companyOrRole: 'Lead Structural Engineer, Zemen Towers',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 4)),
      commentEn:
          'Consistent 28-day cylinder crushing strength with Dangote 42.5R exceeded 54 MPa on our test batches. Ethio Premium delivered 3 trailers directly to our Bole site at 5:00 AM on schedule without delay.',
      commentAm:
          'ለዘመን ታወርስ ግንባታ የተጠቀምነው የዳንጎቴ ሲሚንቶ እጅግ አስተማማኝ ጥንካሬ አሳይቷል። በሰዓቱ ወደ ቦሌ ሳይታችን ያለምንም መጓተት አድርሰዋል፣ በጣም እናመሰግናለን።',
    ),
    Review(
      id: 'rev-2',
      productId: 'p-rebar-16',
      authorName: 'Tewodros Alemu',
      companyOrRole: 'Site Project Manager, Yeka Heights',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 7)),
      commentEn:
          'Standard ASTM Grade 60 deformation ribs on #16 rebar. ECAE certificate arrived with the dispatch truck. Highly recommended for heavy shear walls and columns.',
      commentAm:
          'የባለ #16 የአርማታ ፌሮ ብረቱ ጥራትና ደረጃው እጅግ አስተማማኝ ነው። የጥራት ማረጋገጫ ሰነዱ ከመኪናው ጋር አብሮ ደርሶናል።',
    ),
    Review(
      id: 'rev-3',
      productId: 'p-steel-tubo-80x80',
      authorName: 'Ato Solomon Mengistu',
      companyOrRole: 'Managing Director, Abyssinia Construction GC-1',
      rating: 4.9,
      date: DateTime.now().subtract(const Duration(days: 12)),
      commentEn:
          'We ordered 80×80×3mm structural steel tubes (ቱቦላሬ) for our industrial warehouse roof trusses in Kality. Perfect dimensional tolerances and seamless delivery documentation.',
      commentAm:
          'ለቃሊቲ የኢንዱስትሪ መጋዘን ፕሮጀክታችን ባለ 80×80×3ሚሜ ቱቦላሬ የመዋቅር ብረት አዝዘን በትክክለኛ ልኬትና በታማኝነት ደርሶናል።',
    ),
    Review(
      id: 'rev-4',
      productId: 'p-roof-ega-28',
      authorName: 'Sara Tadesse',
      companyOrRole: 'Architectural Contractor, Studio Luxe',
      rating: 4.9,
      date: DateTime.now().subtract(const Duration(days: 18)),
      commentEn:
          'The 28-gauge EGA roofing sheets have genuine thickness and flawless weather-resistant coating at 1,100 ETB/m. Zero shade variation across the entire order.',
      commentAm:
          'የባለ 28 ጌጅ የኢጂኤ የጣሪያ ቆርቆሮው ውፍረትና ጥራት እጅግ አስተማማኝ ነው። ምንም ዓይነት የቀለም ልዩነት የለውም።',
    ),
  ];

  static List<Review> getReviewsForProduct(String productId) {
    return _reviews.where((r) => r.productId == productId).toList();
  }

  static List<Review> getFeaturedTestimonials() {
    return _reviews.take(3).toList();
  }

  static void addReview(Review review) {
    _reviews.insert(0, review);
  }
}
