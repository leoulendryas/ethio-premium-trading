import '../models/review.dart';

class ReviewService {
  ReviewService._();

  static final List<Review> _reviews = [
    Review(
      id: 'rev-1',
      productId: 'p-dangote-opc',
      authorName: 'Eng. Dawit Kebede',
      companyOrRole: 'Lead Structural Engineer, Zemen Towers',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 4)),
      commentEn:
          'Consistent 28-day cylinder crushing strength exceeded 54 MPa on our test batches. Ethio Premium delivered 3 trailers directly to our Bole site at 5:00 AM on schedule without delay.',
      commentAm:
          'ለዘመን ታወርስ ግንባታ የተጠቀምነው ሲሚንቶ እጅግ አስተማማኝ ጥንካሬ አሳይቷል። በሰዓቱ ወደ ቦሌ ሳይታችን ያለምንም መጓተት አድርሰዋል፣ በጣም እናመሰግናለን።',
    ),
    Review(
      id: 'rev-2',
      productId: 'p-dangote-opc',
      authorName: 'Ato Solomon Mengistu',
      companyOrRole: 'Managing Director, Abyssinia Construction GC-1',
      rating: 4.8,
      date: DateTime.now().subtract(const Duration(days: 12)),
      commentEn:
          'Excellent packaging with zero sack tear or moisture during transport. Fair wholesale rates and seamless Chapa payment options.',
      commentAm:
          'የሲሚንቶው ማሸጊያ ንጹህና ያልተቀደደ ነበር። የቻፓ ክፍያ ሂደቱ በጣም ፈጣንና ግልጽ ነው።',
    ),
    Review(
      id: 'rev-3',
      productId: 'p-rebar-16mm',
      authorName: 'Tewodros Alemu',
      companyOrRole: 'Site Project Manager, Yeka Heights',
      rating: 5.0,
      date: DateTime.now().subtract(const Duration(days: 7)),
      commentEn:
          'Standard ASTM Grade 60 deformation ribs. ECAE certificate arrived with the dispatch truck. Highly recommended for heavy shear walls.',
      commentAm:
          'የብረቱ ጥራትና ደረጃው እጅግ አስተማማኝ ነው። የጥራት ማረጋገጫ ሰነዱ ከመኪናው ጋር አብሮ ደርሶናል።',
    ),
    Review(
      id: 'rev-4',
      productId: 'p-porcelain-tiles',
      authorName: 'Sara Tadesse',
      companyOrRole: 'Interior Designer & Architect, Studio Luxe',
      rating: 4.9,
      date: DateTime.now().subtract(const Duration(days: 18)),
      commentEn:
          'The marble pattern matching on these rectified porcelain tiles is flawless. Zero shade variation across 40 cartons installed.',
      commentAm:
          'የፖርሲሊን ንጣፉ ውበትና ጥራት እጅግ አስደናቂ ነው። ምንም ዓይነት የከለር ልዩነት የለውም።',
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
