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
  final double discountPercent;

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
    this.discountPercent = 0.0,
  });

  bool get hasDiscount => discountPercent > 0;

  double get discountedPriceEtb {
    if (!hasDiscount) return priceEtb;
    final discounted = priceEtb * (1.0 - (discountPercent / 100.0));
    return discounted > 0 ? discounted : 0.0;
  }

  String getName(String lang) => lang == 'am' ? nameAm : nameEn;
  String getDescription(String lang) => lang == 'am' ? descriptionAm : descriptionEn;
  String getUnit(String lang) => lang == 'am' ? unitAm : unitEn;
  String getCategoryName(String lang) => lang == 'am' ? categoryNameAm : categoryNameEn;

  Product copyWith({
    String? id,
    String? nameEn,
    String? nameAm,
    String? categoryId,
    String? categoryNameEn,
    String? categoryNameAm,
    double? priceEtb,
    String? unitEn,
    String? unitAm,
    double? rating,
    int? reviewCount,
    String? imageUrl,
    List<String>? gallery,
    String? descriptionEn,
    String? descriptionAm,
    Map<String, String>? specs,
    bool? isFeatured,
    bool? isPopular,
    bool? inStock,
    double? discountPercent,
  }) {
    return Product(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameAm: nameAm ?? this.nameAm,
      categoryId: categoryId ?? this.categoryId,
      categoryNameEn: categoryNameEn ?? this.categoryNameEn,
      categoryNameAm: categoryNameAm ?? this.categoryNameAm,
      priceEtb: priceEtb ?? this.priceEtb,
      unitEn: unitEn ?? this.unitEn,
      unitAm: unitAm ?? this.unitAm,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      imageUrl: imageUrl ?? this.imageUrl,
      gallery: gallery ?? this.gallery,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionAm: descriptionAm ?? this.descriptionAm,
      specs: specs ?? this.specs,
      isFeatured: isFeatured ?? this.isFeatured,
      isPopular: isPopular ?? this.isPopular,
      inStock: inStock ?? this.inStock,
      discountPercent: discountPercent ?? this.discountPercent,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nameEn': nameEn,
      'nameAm': nameAm,
      'categoryId': categoryId,
      'categoryNameEn': categoryNameEn,
      'categoryNameAm': categoryNameAm,
      'priceEtb': priceEtb,
      'unitEn': unitEn,
      'unitAm': unitAm,
      'rating': rating,
      'reviewCount': reviewCount,
      'imageUrl': imageUrl,
      'gallery': gallery,
      'descriptionEn': descriptionEn,
      'descriptionAm': descriptionAm,
      'specs': specs,
      'isFeatured': isFeatured,
      'isPopular': isPopular,
      'inStock': inStock,
      'discountPercent': discountPercent,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String? ?? '',
      nameEn: json['nameEn'] as String? ?? '',
      nameAm: json['nameAm'] as String? ?? '',
      categoryId: json['categoryId'] as String? ?? '',
      categoryNameEn: json['categoryNameEn'] as String? ?? '',
      categoryNameAm: json['categoryNameAm'] as String? ?? '',
      priceEtb: (json['priceEtb'] as num?)?.toDouble() ?? 0.0,
      unitEn: json['unitEn'] as String? ?? 'pcs',
      unitAm: json['unitAm'] as String? ?? 'ፍሬ',
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 10,
      imageUrl: json['imageUrl'] as String? ?? '',
      gallery: (json['gallery'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      descriptionEn: json['descriptionEn'] as String? ?? '',
      descriptionAm: json['descriptionAm'] as String? ?? '',
      specs: (json['specs'] as Map<String, dynamic>?)?.map((k, v) => MapEntry(k, v.toString())) ?? {},
      isFeatured: json['isFeatured'] as bool? ?? false,
      isPopular: json['isPopular'] as bool? ?? false,
      inStock: json['inStock'] as bool? ?? true,
      discountPercent: (json['discountPercent'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
