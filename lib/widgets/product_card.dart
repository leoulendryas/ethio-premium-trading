import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/product.dart';
import '../providers/app_state.dart';

class ProductCard extends StatefulWidget {
  final Product product;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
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
            children: [
              // Product Image container with Category Tag & In Stock
              Stack(
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    color: isDark ? AppColors.darkCard : const Color(0xFFEAEAEA),
                    child: Image.network(
                      p.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, stack) => Center(
                        child: Icon(
                          Icons.construction,
                          size: 48,
                          color: isDark ? AppColors.darkBorderLight : Colors.grey,
                        ),
                      ),
                      loadingBuilder: (ctx, child, progress) {
                        if (progress == null) return child;
                        return const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.redPrimary,
                          ),
                        );
                      },
                    ),
                  ),
                  // Category Badge (Sharp)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      color: AppColors.pureBlack.withValues(alpha: 0.85),
                      child: Text(
                        p.getCategoryName(appState.currentLanguage).toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                          color: AppColors.pureWhite,
                        ),
                      ),
                    ),
                  ),
                  // In Stock Tag
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      color: p.inStock ? AppColors.success : AppColors.warning,
                      child: Text(
                        p.inStock ? appState.tr('inStock') : appState.tr('outOfStock'),
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: AppColors.pureWhite,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Product Info & Price
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Rating & Review count
                    Row(
                      children: [
                        const Icon(Icons.star, size: 14, color: AppColors.starGold),
                        const SizedBox(width: 4),
                        Text(
                          p.rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '(${p.reviewCount})',
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Title
                    Text(
                      p.getName(appState.currentLanguage),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.headingFont(
                        context,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                        isAmharic: isAm,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Unit
                    Text(
                      p.getUnit(appState.currentLanguage),
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Price & Add to Cart button
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${currencyFormatter.format(p.priceEtb)} ${appState.tr('unitEtb')}',
                                style: AppTheme.headingFont(
                                  context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.redPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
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
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: const BoxDecoration(
                              color: AppColors.redPrimary,
                              borderRadius: BorderRadius.zero,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.add, size: 16, color: AppColors.pureWhite),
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
