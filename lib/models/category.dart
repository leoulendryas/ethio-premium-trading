class Category {
  final String id;
  final String nameEn;
  final String nameAm;
  final String descriptionEn;
  final String descriptionAm;
  final String icon;
  final int itemCount;
  final String imageUrl;

  const Category({
    required this.id,
    required this.nameEn,
    required this.nameAm,
    required this.descriptionEn,
    required this.descriptionAm,
    required this.icon,
    required this.itemCount,
    required this.imageUrl,
  });

  String getName(String lang) => lang == 'am' ? nameAm : nameEn;
  String getDescription(String lang) => lang == 'am' ? descriptionAm : descriptionEn;
}
