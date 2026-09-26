class Review {
  final String id;
  final String productId;
  final String authorName;
  final String companyOrRole;
  final double rating;
  final DateTime date;
  final String commentEn;
  final String commentAm;
  final bool isVerifiedBuyer;

  const Review({
    required this.id,
    required this.productId,
    required this.authorName,
    required this.companyOrRole,
    required this.rating,
    required this.date,
    required this.commentEn,
    required this.commentAm,
    this.isVerifiedBuyer = true,
  });

  String getComment(String lang) => lang == 'am' ? commentAm : commentEn;
}
