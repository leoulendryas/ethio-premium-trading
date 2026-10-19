import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/product.dart';
import '../providers/app_state.dart';
import '../services/product_repository.dart';
import '../services/review_service.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_product_image.dart';
import '../widgets/product_card.dart';
import '../widgets/review_modal.dart';
import '../widgets/section_heading.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedImageIndex = 0;
  int _quantity = 1;
  String _selectedRoofingColor = 'Steel Color (Alu-Zinc)';
  late final TextEditingController _qtyController;

  @override
  void initState() {
    super.initState();
    _qtyController = TextEditingController(text: '$_quantity');
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  void _updateQuantity(int newQty) {
    if (newQty < 1) newQty = 1;
    setState(() {
      _quantity = newQty;
      _qtyController.text = '$_quantity';
    });
  }

  void _onQtyTextChanged(String val) {
    final parsed = int.tryParse(val.trim());
    if (parsed != null && parsed > 0) {
      setState(() {
        _quantity = parsed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final currencyFormatter = NumberFormat('#,##0.00', 'en_US');

    final product = ProductRepository.getProductById(widget.productId) ??
        ProductRepository.products.first;

    final relatedProducts = ProductRepository.getRelatedProducts(
      product.categoryId,
      product.id,
    );

    final reviews = ReviewService.getReviewsForProduct(product.id);
    final isApp = appState.isMobileAppMode;

    return Scaffold(
      appBar: isApp
          ? _buildAppDetailAppBar(context, product, appState, isDark)
          : const AppHeader(activeRoute: '/products'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/products'),
      bottomNavigationBar: isApp
          ? _buildAppStickyBottomBar(context, product, appState, isDark, isAm, currencyFormatter)
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Breadcrumbs Bar (ONLY on website)
            if (!isApp)
              Container(
                width: double.infinity,
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : 24,
                  vertical: 16,
                ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1300),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.of(context).pushReplacementNamed('/'),
                        child: Text(
                          appState.tr('breadcrumbHome'),
                          style: TextStyle(
                            fontSize: 13,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('/', style: TextStyle(fontSize: 13, color: AppColors.redPrimary)),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () {
                          appState.setSelectedCategory(product.categoryId);
                          Navigator.of(context).pushReplacementNamed('/products');
                        },
                        child: Text(
                          product.getCategoryName(appState.currentLanguage),
                          style: TextStyle(
                            fontSize: 13,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('/', style: TextStyle(fontSize: 13, color: AppColors.redPrimary)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          product.getName(appState.currentLanguage),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.redPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Product Hero Presentation Area
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1300),
                  child: isDesktop
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Gallery on Left
                            Expanded(
                              flex: 5,
                              child: _imageGallery(context, product, isDark),
                            ),
                            const SizedBox(width: 48),
                            // Details on Right
                            Expanded(
                              flex: 6,
                              child: _productPurchaseDetails(
                                context,
                                product,
                                isDark,
                                isAm,
                                appState,
                                currencyFormatter,
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _imageGallery(context, product, isDark),
                            const SizedBox(height: 32),
                            _productPurchaseDetails(
                              context,
                              product,
                              isDark,
                              isAm,
                              appState,
                              currencyFormatter,
                            ),
                          ],
                        ),
                ),
              ),
            ),

            // Specifications Table
            Container(
              width: double.infinity,
              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 50,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1300),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeading(
                        title: appState.tr('specifications'),
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _specsTable(context, product, isDark, isAm),
                    ],
                  ),
                ),
              ),
            ),

            // Customer Reviews Section
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 50,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1300),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: SectionHeading(
                              title: appState.tr('customerReviews'),
                              subtitle: '${product.rating.toStringAsFixed(1)} ★ (${reviews.length} reviews)',
                              isAmharic: isAm,
                              isDark: isDark,
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () async {
                              final updated = await showDialog<bool>(
                                context: context,
                                builder: (_) => ReviewModal(
                                  productId: product.id,
                                  productName: product.getName(appState.currentLanguage),
                                ),
                              );
                              if (updated == true) setState(() {});
                            },
                            icon: const Icon(Icons.rate_review_outlined, size: 16),
                            label: Text(appState.tr('writeReview')),
                          ),
                        ],
                      ),
                      if (reviews.isEmpty)
                        Text(
                          isAm
                              ? 'ለዚህ ዕቃ የተሰጠ አስተያየት የለም። የመጀመሪያው አስተያየት ሰጪ ይሁኑ!'
                              : 'No reviews yet for this material. Be the first contractor to write a review!',
                          style: TextStyle(
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        )
                      else
                        ...reviews.map((r) => _reviewItem(context, r, isDark, isAm)),
                    ],
                  ),
                ),
              ),
            ),

            // Related Products
            if (relatedProducts.isNotEmpty)
              Container(
                width: double.infinity,
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : 20,
                  vertical: 50,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeading(
                          title: appState.tr('relatedProducts'),
                          isAmharic: isAm,
                          isDark: isDark,
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final colCount = isDesktop ? 3 : 1;
                            final cardWidth =
                                (constraints.maxWidth - (colCount - 1) * 20) / colCount;

                            return Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              children: relatedProducts.map((p) {
                                return SizedBox(
                                  width: cardWidth,
                                  child: ProductCard(product: p),
                                );
                              }).toList(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Footer (ONLY on website)
            if (!isApp)
              const AppFooter()
            else
              const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppDetailAppBar(
    BuildContext context,
    Product product,
    AppState appState,
    bool isDark,
  ) {
    return AppBar(
      backgroundColor: isDark ? AppColors.darkBackground : Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      title: Text(
        product.getName(appState.currentLanguage),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTheme.headingFont(
          context,
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
        ),
      ),
      actions: [
        IconButton(
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                Icons.shopping_bag_outlined,
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
              ),
              if (appState.cartCount > 0)
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1.5),
                    decoration: const BoxDecoration(
                      color: AppColors.redPrimary,
                    ),
                    constraints: const BoxConstraints(minWidth: 15, minHeight: 15),
                    child: Text(
                      '${appState.cartCount}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          onPressed: () => Navigator.of(context).pushNamed('/cart'),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          height: 1,
        ),
      ),
    );
  }

  Widget _buildAppStickyBottomBar(
    BuildContext context,
    Product product,
    AppState appState,
    bool isDark,
    bool isAm,
    NumberFormat formatter,
  ) {
    final totalPrice = appState.getProductDisplayPrice(product) * _quantity;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(
        16,
        10,
        16,
        MediaQuery.of(context).padding.bottom > 0
            ? MediaQuery.of(context).padding.bottom + 8
            : 14,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Quantity Stepper + Kuntal Input Field
          Row(
            children: [
              // Stepper with editable text field
              Container(
                height: 42,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                  border: Border.all(
                    color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove, size: 16),
                      visualDensity: VisualDensity.compact,
                      onPressed: () {
                        if (_quantity > 1) _updateQuantity(_quantity - 1);
                      },
                    ),
                    SizedBox(
                      width: 44,
                      child: TextField(
                        controller: _qtyController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: _onQtyTextChanged,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add, size: 16),
                      visualDensity: VisualDensity.compact,
                      onPressed: () => _updateQuantity(_quantity + 1),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              // Dedicated field next to stepper to write kuntal easily
              Expanded(
                child: Container(
                  height: 42,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                    border: Border.all(
                      color: AppColors.redPrimary.withValues(alpha: 0.7),
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.edit_note, size: 18, color: AppColors.redPrimary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: TextField(
                          controller: _qtyController,
                          keyboardType: TextInputType.number,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            hintText: isAm ? 'ኩንታል ጻፍ...' : 'Write kuntal...',
                            hintStyle: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                            ),
                            suffixText: isAm ? 'ኩንታል' : 'Kuntal',
                            suffixStyle: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: AppColors.redPrimary,
                            ),
                            contentPadding: EdgeInsets.zero,
                          ),
                          onChanged: _onQtyTextChanged,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Add to Cart Button with total price
          SizedBox(
            height: 44,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redPrimary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                elevation: 0,
              ),
              onPressed: () {
                appState.addToCart(product, quantity: _quantity);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.white, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            isAm
                                ? '$_quantity ${product.getName('am')} ወደ ጋሪ ታክሏል!'
                                : 'Added $_quantity item(s) to cart!',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    backgroundColor: AppColors.pureBlack,
                    duration: const Duration(seconds: 2),
                    action: SnackBarAction(
                      label: isAm ? 'ጋሪ እይ' : 'View Cart',
                      textColor: AppColors.redPrimary,
                      onPressed: () => Navigator.of(context).pushNamed('/cart'),
                    ),
                  ),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add_shopping_cart, size: 18),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      '${appState.tr('addToCart')} (${formatter.format(totalPrice)} ETB)',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _imageGallery(BuildContext context, Product product, bool isDark) {
    final images = product.gallery.isNotEmpty ? product.gallery : [product.imageUrl];

    return Column(
      children: [
        // Main Active Image
        Container(
          height: 380,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: AppProductImage(
            imagePath: images[_selectedImageIndex % images.length],
            fit: BoxFit.cover,
            errorBuilder: (ctx, err, stack) => const Center(
              child: Icon(Icons.image_not_supported, size: 48),
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Thumbnails
        if (images.length > 1)
          Row(
            children: images.asMap().entries.map((entry) {
              final idx = entry.key;
              final imgUrl = entry.value;
              final isSelected = _selectedImageIndex == idx;

              return InkWell(
                onTap: () => setState(() => _selectedImageIndex = idx),
                child: Container(
                  width: 80,
                  height: 80,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected ? AppColors.redPrimary : AppColors.darkBorder,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: AppProductImage(
                    imagePath: imgUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, stack) => const Icon(Icons.image, size: 24),
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _productPurchaseDetails(
    BuildContext context,
    Product product,
    bool isDark,
    bool isAm,
    AppState appState,
    NumberFormat formatter,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category Badge, Stock & Discount
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              color: AppColors.redPrimary,
              child: Text(
                product.getCategoryName(appState.currentLanguage).toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              color: product.inStock ? AppColors.success : AppColors.warning,
              child: Text(
                product.inStock ? appState.tr('inStock') : appState.tr('outOfStock'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            if (product.hasDiscount)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.redPrimary,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.local_offer, size: 12, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      '-${product.discountPercent.toStringAsFixed(product.discountPercent.truncateToDouble() == product.discountPercent ? 0 : 1)}% ${isAm ? "ቅናሽ" : "OFF"}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),

        // Title
        Text(
          product.getName(appState.currentLanguage),
          style: AppTheme.headingFont(
            context,
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            isAmharic: isAm,
          ),
        ),
        const SizedBox(height: 12),

        // Rating
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          runSpacing: 4,
          children: [
            ...List.generate(
              5,
              (idx) => const Icon(Icons.star, size: 18, color: AppColors.starGold),
            ),
            const SizedBox(width: 4),
            Text(
              '${product.rating} (${product.reviewCount} ${isAm ? "ግምገማዎች" : "verified ratings"})',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Price
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 6,
          children: [
            Text(
              '${formatter.format(appState.getProductDisplayPrice(product))} ${appState.tr('unitEtb')}',
              style: AppTheme.headingFont(
                context,
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: AppColors.redPrimary,
              ),
            ),
            if (product.hasDiscount) ...[
              Text(
                '${formatter.format(appState.getProductOriginalDisplayPrice(product))} ${appState.tr('unitEtb')}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: Colors.red.shade400,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.redPrimary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.redPrimary.withValues(alpha: 0.4)),
                ),
                child: Text(
                  isAm
                      ? '${formatter.format(appState.getProductOriginalDisplayPrice(product) - appState.getProductDisplayPrice(product))} ብር ይቆጥቡ'
                      : 'Save ${formatter.format(appState.getProductOriginalDisplayPrice(product) - appState.getProductDisplayPrice(product))} ETB',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.redPrimary,
                  ),
                ),
              ),
            ],
            Text(
              '/ ${product.getUnit(appState.currentLanguage)}',
              style: TextStyle(
                fontSize: 15,
                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

         // VAT Option Selector in Product Details
         Container(
           padding: const EdgeInsets.all(12),
           decoration: BoxDecoration(
             color: isDark ? AppColors.darkCard : AppColors.lightCard,
             border: Border.all(
               color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
             ),
           ),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Text(
                     isAm ? 'የየታክስ (VAT) ምርጫ' : 'VAT OPTION',
                     style: const TextStyle(
                       fontSize: 12,
                       fontWeight: FontWeight.w800,
                       color: AppColors.redPrimary,
                     ),
                   ),
                   Text(
                     appState.pricesWithVat
                         ? (isAm ? 'ከ 15% VAT ጋር' : 'With VAT (+15%)')
                         : (isAm ? 'ያለ VAT (መደበኛ)' : 'Without VAT'),
                     style: TextStyle(
                       fontSize: 12,
                       fontWeight: FontWeight.w700,
                       color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                     ),
                   ),
                 ],
               ),
               const SizedBox(height: 8),
               Row(
                 children: [
                   Expanded(
                     child: InkWell(
                       onTap: () => appState.setPricesWithVat(false),
                       child: Container(
                         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                         decoration: BoxDecoration(
                           color: !appState.pricesWithVat
                               ? AppColors.redPrimary
                               : (isDark ? AppColors.darkSurface : Colors.white),
                           border: Border.all(
                             color: !appState.pricesWithVat
                                 ? AppColors.redPrimary
                                 : (isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
                           ),
                         ),
                         child: Center(
                           child: Text(
                             isAm ? 'ያለ VAT' : 'Without VAT',
                             style: TextStyle(
                               fontSize: 11,
                               fontWeight: !appState.pricesWithVat ? FontWeight.w800 : FontWeight.w600,
                               color: !appState.pricesWithVat
                                   ? Colors.white
                                   : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
                             ),
                           ),
                         ),
                       ),
                     ),
                   ),
                   const SizedBox(width: 8),
                   Expanded(
                     child: InkWell(
                       onTap: () => appState.setPricesWithVat(true),
                       child: Container(
                         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                         decoration: BoxDecoration(
                           color: appState.pricesWithVat
                               ? AppColors.redPrimary
                               : (isDark ? AppColors.darkSurface : Colors.white),
                           border: Border.all(
                             color: appState.pricesWithVat
                                 ? AppColors.redPrimary
                                 : (isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
                           ),
                         ),
                         child: Center(
                           child: Text(
                             isAm ? 'ከ 15% VAT ጋር' : 'With VAT (+15%)',
                             style: TextStyle(
                               fontSize: 11,
                               fontWeight: appState.pricesWithVat ? FontWeight.w800 : FontWeight.w600,
                               color: appState.pricesWithVat
                                   ? Colors.white
                                   : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
                             ),
                           ),
                         ),
                       ),
                     ),
                   ),
                 ],
               ),
             ],
           ),
         ),
         const SizedBox(height: 20),

        // Description
        Text(
          product.getDescription(appState.currentLanguage),
          style: TextStyle(
            fontSize: 15,
            height: 1.6,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 28),

        // Quantity Selector & Steppers + Kuntal Input Field
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 10,
          children: [
            Text(
              isAm ? 'መጠን / ኩንታል:' : 'Qty / Kuntal:',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            // Stepper with editable text field
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                border: Border.all(
                  color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove, size: 16),
                    onPressed: () {
                      if (_quantity > 1) _updateQuantity(_quantity - 1);
                    },
                  ),
                  SizedBox(
                    width: 50,
                    child: TextField(
                      controller: _qtyController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: _onQtyTextChanged,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, size: 16),
                    onPressed: () => _updateQuantity(_quantity + 1),
                  ),
                ],
              ),
            ),
            // Dedicated place to write kuntal directly for large amounts
            Container(
              height: 44,
              width: 175,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                border: Border.all(
                  color: AppColors.redPrimary.withValues(alpha: 0.7),
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.edit_note, size: 18, color: AppColors.redPrimary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      controller: _qtyController,
                      keyboardType: TextInputType.number,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        hintText: isAm ? 'ኩንታል ጻፍ...' : 'Write kuntal...',
                        hintStyle: TextStyle(
                          fontSize: 12,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                        suffixText: isAm ? 'ኩንታል' : 'Kuntal',
                        suffixStyle: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.redPrimary,
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: _onQtyTextChanged,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // Roofing Sheet Color Selector (if roofing category)
        if (product.categoryId == 'roofing') ...[
          const SizedBox(height: 24),
          Text(
            isAm ? 'የቆርቆሮ ከለር (ቀለም) ይምረጡ:' : 'Select Roofing Sheet Color:',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _colorOption(context, 'Red (ቀይ)', const Color(0xFFD32F2F), isDark, isAm),
              _colorOption(context, 'Green (አረንጓዴ)', const Color(0xFF388E3C), isDark, isAm),
              _colorOption(context, 'Blue (ሰማያዊ)', const Color(0xFF1976D2), isDark, isAm),
              _colorOption(context, 'Steel Color (የብረት ከለር)', const Color(0xFF9E9E9E), isDark, isAm),
            ],
          ),
        ],
        const SizedBox(height: 28),

        // Action Buttons: Add to Cart + Request Bulk Quote
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            ElevatedButton.icon(
              onPressed: () {
                appState.addToCart(
                  product,
                  quantity: _quantity,
                  selectedColor: product.categoryId == 'roofing' ? _selectedRoofingColor : null,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '$_quantity x ${product.getName(appState.currentLanguage)}${product.categoryId == 'roofing' ? ' ($_selectedRoofingColor)' : ''} ${isAm ? "ወደ ጋሪ ተጨምሯል" : "added to cart"}',
                    ),
                    backgroundColor: AppColors.redPrimary,
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                  ),
                );
              },
              icon: const Icon(Icons.shopping_bag_outlined, size: 18),
              label: Text(appState.tr('addToCart')),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pushNamed('/quote'),
              icon: const Icon(Icons.request_quote_outlined, size: 18),
              label: Text(appState.tr('requestBulkQuote')),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _specsTable(BuildContext context, Product product, bool isDark, bool isAm) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        children: product.specs.entries.map((entry) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    entry.key,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Text(
                    entry.value,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _reviewItem(BuildContext context, dynamic r, bool isDark, bool isAm) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Text(
                    r.authorName,
                    style: AppTheme.headingFont(
                      context,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    color: AppColors.success.withValues(alpha: 0.2),
                    child: Text(
                      isAm ? 'የተረጋገጠ ገዢ' : 'VERIFIED BUYER',
                      style: const TextStyle(
                        fontSize: 9,
                        color: AppColors.success,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  5,
                  (i) => Icon(
                    i < r.rating ? Icons.star : Icons.star_border,
                    size: 14,
                    color: AppColors.starGold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            r.companyOrRole,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.redPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            r.getComment(isAm ? 'am' : 'en'),
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorOption(BuildContext context, String colorName, Color colorVal, bool isDark, bool isAm) {
    final isSelected = _selectedRoofingColor == colorName;
    return InkWell(
      onTap: () => setState(() => _selectedRoofingColor = colorName),
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.redPrimary.withValues(alpha: 0.15) : (isDark ? AppColors.darkCard : AppColors.lightBackground),
          border: Border.all(
            color: isSelected ? AppColors.redPrimary : (isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: colorVal,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              colorName,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
