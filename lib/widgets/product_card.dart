import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/product.dart';
import '../providers/app_state.dart';
import 'app_product_image.dart';

class ProductCard extends StatefulWidget {
  final Product product;
  final VoidCallback? onTap;
  final bool? isCompact;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.isCompact,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final p = widget.product;
    final currencyFormatter = NumberFormat('#,##0', 'en_US');
    final isMobile = widget.isCompact ?? (MediaQuery.of(context).size.width < 640);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          border: Border.all(
            color: _isHovered
                ? AppColors.redPrimary
                : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
            width: _isHovered ? 1.5 : 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.redPrimary.withValues(alpha: 0.18),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: InkWell(
          onTap: widget.onTap ??
              () {
                Navigator.of(context).pushNamed(
                  '/product-detail',
                  arguments: p.id,
                );
              },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Product Image container with Category Tag & In Stock
              Stack(
                children: [
                  Container(
                    height: isMobile ? 96 : 200,
                    width: double.infinity,
                    color: isDark ? AppColors.darkCard : const Color(0xFFEAEAEA),
                    child: AppProductImage(
                      imagePath: p.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, stack) => Center(
                        child: Icon(
                          Icons.construction,
                          size: isMobile ? 32 : 48,
                          color: isDark ? AppColors.darkBorderLight : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  // Category Badge (Sharp)
                  Positioned(
                    top: isMobile ? 6 : 12,
                    left: isMobile ? 6 : 12,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 5 : 10,
                        vertical: isMobile ? 2 : 4,
                      ),
                      color: AppColors.pureBlack.withValues(alpha: 0.85),
                      child: Text(
                        p.getCategoryName(appState.currentLanguage).toUpperCase(),
                        style: TextStyle(
                          fontSize: isMobile ? 8 : 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: isMobile ? 0.4 : 0.8,
                          color: AppColors.pureWhite,
                        ),
                      ),
                    ),
                  ),
                  // In Stock Tag
                  Positioned(
                    top: isMobile ? 6 : 12,
                    right: isMobile ? 6 : 12,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 5 : 8,
                        vertical: isMobile ? 2 : 4,
                      ),
                      color: p.inStock ? AppColors.success : AppColors.warning,
                      child: Text(
                        p.inStock ? appState.tr('inStock') : appState.tr('outOfStock'),
                        style: TextStyle(
                          fontSize: isMobile ? 8 : 9,
                          fontWeight: FontWeight.w800,
                          color: AppColors.pureWhite,
                        ),
                      ),
                    ),
                  ),
                  // Discount Badge
                  if (p.hasDiscount)
                    Positioned(
                      bottom: isMobile ? 6 : 10,
                      left: isMobile ? 6 : 10,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 6 : 8,
                          vertical: isMobile ? 2.5 : 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.redPrimary,
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.45),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.local_offer,
                              size: isMobile ? 9 : 12,
                              color: AppColors.pureWhite,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '-${p.discountPercent.toStringAsFixed(p.discountPercent.truncateToDouble() == p.discountPercent ? 0 : 1)}% ${isAm ? "ቅናሽ" : "OFF"}',
                              style: TextStyle(
                                fontSize: isMobile ? 8.5 : 10.5,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.4,
                                color: AppColors.pureWhite,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),

              // Product Info & Price
              Padding(
                padding: EdgeInsets.all(isMobile ? 8 : 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Rating & Review count
                    Row(
                      children: [
                        Icon(Icons.star, size: isMobile ? 11 : 14, color: AppColors.starGold),
                        const SizedBox(width: 3),
                        Text(
                          p.rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: isMobile ? 10.5 : 12,
                            fontWeight: FontWeight.w700,
                            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '(${p.reviewCount})',
                          style: TextStyle(
                            fontSize: isMobile ? 9.5 : 11,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isMobile ? 3 : 8),

                    // Title
                    Text(
                      p.getName(appState.currentLanguage),
                      maxLines: isMobile ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.headingFont(
                        context,
                        fontSize: isMobile ? 12 : 15,
                        fontWeight: FontWeight.w700,
                        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                        isAmharic: isAm,
                      ),
                    ),
                    if (!isMobile) ...[
                      const SizedBox(height: 6),
                      // Unit
                      Text(
                        p.getUnit(appState.currentLanguage),
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                    SizedBox(height: isMobile ? 4 : 14),

                    // Price & Add to Cart button
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (p.hasDiscount) ...[
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  spacing: 6,
                                  runSpacing: 2,
                                  children: [
                                    Text(
                                      '${currencyFormatter.format(appState.getProductDisplayPrice(p))} ${appState.tr('unitEtb')}',
                                      style: AppTheme.headingFont(
                                        context,
                                        fontSize: isMobile ? 12 : 16,
                                        fontWeight: FontWeight.w900,
                                        color: AppColors.redPrimary,
                                      ),
                                    ),
                                    Text(
                                      '${currencyFormatter.format(appState.getProductOriginalDisplayPrice(p))} ${appState.tr('unitEtb')}',
                                      style: TextStyle(
                                        fontSize: isMobile ? 9.5 : 11.5,
                                        fontWeight: FontWeight.w600,
                                        decoration: TextDecoration.lineThrough,
                                        decorationColor: Colors.red.shade400,
                                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ] else ...[
                                Text(
                                  '${currencyFormatter.format(appState.getProductDisplayPrice(p))} ${appState.tr('unitEtb')}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTheme.headingFont(
                                    context,
                                    fontSize: isMobile ? 12.5 : 17,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.redPrimary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
                        // Quick Add to Cart button
                        InkWell(
                          onTap: () {
                            appState.addToCart(p, quantity: 1);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${p.getName(appState.currentLanguage)} ${isAm ? "ወደ ጋሪ ተጨምሯል" : "added to cart"}',
                                ),
                                duration: const Duration(seconds: 2),
                                backgroundColor: AppColors.redPrimary,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.zero,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isMobile ? 7 : 14,
                              vertical: isMobile ? 6 : 8,
                            ),
                            decoration: const BoxDecoration(
                              color: AppColors.redPrimary,
                              borderRadius: BorderRadius.zero,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add, size: isMobile ? 14 : 16, color: AppColors.pureWhite),
                                if (!isMobile) ...[
                                  const SizedBox(width: 4),
                                  Text(
                                    appState.tr('addToCart'),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.pureWhite,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
