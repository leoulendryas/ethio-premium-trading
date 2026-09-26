class Product {
  final String id;
  final String nameEn;
  final String nameAm;
  final String categoryId;
  final String categoryNameEn;
  final String categoryNameAm;
  final double priceEtb;
  final String unitEn;
  final String unitAm;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final List<String> gallery;
  final String descriptionEn;
  final String descriptionAm;
  final Map<String, String> specs;
  final bool isFeatured;
  final bool isPopular;
  final bool inStock;

  const Product({
    required this.id,
    required this.nameEn,
    required this.nameAm,
    required this.categoryId,
    required this.categoryNameEn,
    required this.categoryNameAm,
    required this.priceEtb,
    required this.unitEn,
    required this.unitAm,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.gallery,
    required this.descriptionEn,
    required this.descriptionAm,
    required this.specs,
    this.isFeatured = false,
    this.isPopular = false,
    this.inStock = true,
  });

  String getName(String lang) => lang == 'am' ? nameAm : nameEn;
  String getDescription(String lang) => lang == 'am' ? descriptionAm : descriptionEn;
  String getUnit(String lang) => lang == 'am' ? unitAm : unitEn;
  String getCategoryName(String lang) => lang == 'am' ? categoryNameAm : categoryNameEn;
}
