import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/app_product_image.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final currencyFormatter = NumberFormat('#,##0.00', 'en_US');
    final isApp = appState.isMobileAppMode;

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: appState.tr('cartTitle'),
              showSearch: false,
              showLogo: !Navigator.of(context).canPop(),
              showBackButton: Navigator.of(context).canPop(),
            )
          : const AppHeader(activeRoute: '/cart'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/cart'),
      bottomNavigationBar: isApp && appState.cartItems.isNotEmpty
          ? Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.white,
                border: Border(
                  top: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isAm ? 'ጠቅላላ ዋጋ:' : 'Total Amount:',
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                        Text(
                          'ETB ${currencyFormatter.format(appState.total)}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: AppColors.redPrimary,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pushNamed('/checkout'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.redPrimary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                      child: Text(
                        appState.tr('proceedToCheckout'),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header (Website vs Mobile App)
            if (isApp)
              if (appState.cartItems.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${appState.cartCount} ${isAm ? 'እቃዎች በጋሪዎ ውስጥ' : 'items in cart'}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => appState.clearCart(),
                        icon: const Icon(Icons.delete_outline, size: 16),
                        label: Text(appState.tr('clearCart')),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                )
              else
                const SizedBox.shrink()
            else
              Container(
                width: double.infinity,
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : 24,
                  vertical: 40,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          appState.tr('cartTitle'),
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        if (appState.cartItems.isNotEmpty)
                          TextButton.icon(
                            onPressed: () => appState.clearCart(),
                            icon: const Icon(Icons.delete_outline, size: 16),
                            label: Text(appState.tr('clearCart')),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.redAccent,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),

            // Content
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 16 : 20),
                vertical: isApp ? 12 : 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: appState.cartItems.isEmpty
                      ? _emptyCart(context, appState, isDark)
                      : isDesktop
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Left: Cart Line Items
                                Expanded(
                                  flex: 7,
                                  child: _cartItemsList(context, appState, isDark, currencyFormatter),
                                ),
                                const SizedBox(width: 40),
                                // Right: Order Summary Card
                                Expanded(
                                  flex: 4,
                                  child: _orderSummaryCard(context, appState, isDark, currencyFormatter),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                _cartItemsList(context, appState, isDark, currencyFormatter),
                                const SizedBox(height: 32),
                                _orderSummaryCard(context, appState, isDark, currencyFormatter),
                              ],
                            ),
                ),
              ),
            ),

            if (!isApp)
              const AppFooter()
            else
              const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  Widget _emptyCart(BuildContext context, AppState appState, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(60),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        children: [
          const Icon(Icons.shopping_bag_outlined, size: 64, color: AppColors.redPrimary),
          const SizedBox(height: 20),
          Text(
            appState.tr('cartEmpty'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: () {
              if (appState.isMobileAppMode) {
                appState.setMobileTab(1);
              } else {
                Navigator.of(context).pushReplacementNamed('/products');
              }
            },
            child: Text(appState.tr('continueShopping')),
          ),
        ],
      ),
    );
  }

  Widget _cartItemsList(
    BuildContext context,
    AppState appState,
    bool isDark,
    NumberFormat formatter,
  ) {
    return Column(
      children: appState.cartItems.map((item) {
        final p = item.product;

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Product Thumbnail
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
                child: AppProductImage(
                  imagePath: p.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, err, stack) => const Icon(Icons.construction, size: 28),
                ),
              ),
              const SizedBox(width: 18),

              // Title and Price
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.getName(appState.currentLanguage),
                      style: AppTheme.headingFont(
                        context,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (item.selectedColor != null) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        color: AppColors.redPrimary.withValues(alpha: 0.12),
                        child: Text(
                          'Color: ${item.selectedColor}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.redPrimary,
                          ),
                        ),
                      ),
                    ],
                    if (p.hasDiscount) ...[
                      const SizedBox(height: 4),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 6,
                        children: [
                          Text(
                            '${formatter.format(p.discountedPriceEtb)} ${appState.tr('unitEtb')}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.redPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${formatter.format(p.priceEtb)} ${appState.tr('unitEtb')}',
                            style: TextStyle(
                              fontSize: 11,
                              decoration: TextDecoration.lineThrough,
                              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: AppColors.redPrimary,
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Text(
                              '-${p.discountPercent.toInt()}%',
                              style: const TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Text(
                            '/ ${p.getUnit(appState.currentLanguage)}',
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                            ),
                          ),
                        ],
                      ),
                    ] else ...[
                      const SizedBox(height: 4),
                      Text(
                        '${formatter.format(p.priceEtb)} ${appState.tr('unitEtb')} / ${p.getUnit(appState.currentLanguage)}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.redPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),

                    // Quantity Steppers
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 14),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                onPressed: () => appState.updateQuantity(p.id, -1),
                              ),
                              InkWell(
                                onTap: () => _showEditQuantityDialog(context, appState, p.id, item.quantity),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  child: Text(
                                    '${item.quantity}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, size: 14),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                onPressed: () => appState.updateQuantity(p.id, 1),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, size: 18, color: Colors.grey),
                          onPressed: () => appState.removeFromCart(p.id),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Line Total
              Text(
                '${formatter.format(item.totalPrice)} ETB',
                style: AppTheme.headingFont(
                  context,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _orderSummaryCard(
    BuildContext context,
    AppState appState,
    bool isDark,
    NumberFormat formatter,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            appState.tr('orderSummary'),
            style: AppTheme.headingFont(
              context,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 20),
          _summaryRow(appState.tr('subtotal'), '${formatter.format(appState.subtotal)} ETB', isDark),
          const SizedBox(height: 12),
          _summaryRow(appState.tr('estimatedVat'), '${formatter.format(appState.vat)} ETB', isDark),
          const SizedBox(height: 20),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                appState.tr('total'),
                style: AppTheme.headingFont(
                  context,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                '${formatter.format(appState.total)} ETB',
                style: AppTheme.headingFont(
                  context,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppColors.redPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pushNamed('/checkout'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 20),
            ),
            child: Text(
              appState.tr('proceedToCheckout'),
              style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  void _showEditQuantityDialog(
    BuildContext context,
    AppState appState,
    String productId,
    int currentQty,
  ) {
    final controller = TextEditingController(text: '$currentQty');
    final isAm = appState.isAmharic;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isAm ? 'መጠን / ኩንታል ይጻፉ' : 'Enter Quantity / Kuntal'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: isAm ? 'ኩንታል ወይም ብዛት' : 'Quantity / Kuntal',
            suffixText: isAm ? 'ኩንታል' : 'Units',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(isAm ? 'ሰርዝ' : 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final val = int.tryParse(controller.text.trim());
              if (val != null) {
                appState.setQuantity(productId, val);
              }
              Navigator.pop(ctx);
            },
            child: Text(isAm ? 'አረጋግጥ' : 'Update'),
          ),
        ],
      ),
    );
  }
}
