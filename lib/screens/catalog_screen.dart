import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../services/product_repository.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/product_card.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final appState = context.read<AppState>();
    _searchController.text = appState.searchQuery;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final isApp = appState.isMobileAppMode;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final isTablet = screenWidth >= 640 && screenWidth < 1024;

    final filteredProducts = appState.getFilteredProducts();

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'የምርት ማውጫ' : 'Materials Catalog',
              showSearch: false,
            )
          : AppHeader(
              activeRoute: '/products',
              onSearchPressed: () {},
            ),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/products'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Page Header (App-tailored vs Website-tailored)
            if (isApp)
              _buildAppCatalogHeader(context, appState, isDark, isAm, filteredProducts.length)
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
                  constraints: const BoxConstraints(maxWidth: 1300),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Breadcrumb
                      Row(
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
                          Text(
                            appState.tr('breadcrumbProducts'),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.redPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      Text(
                        appState.tr('catalogHeader'),
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                          isAmharic: isAm,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        appState.tr('catalogIntro'),
                        style: TextStyle(
                          fontSize: 15,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Live Search Bar
                      TextField(
                        controller: _searchController,
                        onChanged: (val) => appState.setSearchQuery(val),
                        decoration: InputDecoration(
                          hintText: appState.tr('searchPlaceholder'),
                          prefixIcon: const Icon(Icons.search, color: AppColors.redPrimary),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, size: 18),
                                  onPressed: () {
                                    _searchController.clear();
                                    appState.setSearchQuery('');
                                  },
                                )
                              : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Content Area with Desktop Sidebar or Mobile Filters
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? (screenWidth > 1200 ? 60 : 20) : (isTablet ? 20 : 12),
                vertical: isDesktop ? 40 : (isTablet ? 30 : 16),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1300),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Desktop Filter Sidebar
                      if (isDesktop)
                        SizedBox(
                          width: 280,
                          child: _filterSidebar(context, appState, isDark, isAm),
                        ),

                      if (isDesktop) const SizedBox(width: 36),

                      // Products Grid Area
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Mobile/Tablet Filter Button & Sort Header (website mode only)
                            if (!isApp) ...[
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 12,
                                runSpacing: 10,
                                children: [
                                  // Results Count
                                  Text(
                                    appState.tr('showingResults', params: {
                                      'count': filteredProducts.length.toString(),
                                    }),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                                    ),
                                  ),

                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      // Mobile Filter BottomSheet Trigger
                                      if (!isDesktop) ...[
                                        OutlinedButton.icon(
                                          onPressed: () => _openMobileFilterSheet(context, appState),
                                          icon: const Icon(Icons.tune, size: 16),
                                          label: Text(isAm ? 'ማጣሪያ' : 'Filter'),
                                          style: OutlinedButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 10,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                      ],

                                      // Sort dropdown
                                      _sortDropdown(context, appState, isDark, isAm),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                            ],

                            // Products Grid or Empty State
                            if (filteredProducts.isEmpty)
                              _emptyState(context, appState, isDark, isAm)
                            else
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final isMobile = !isDesktop && !isTablet;
                                  final colCount = isDesktop ? 3 : 2;
                                  final spacing = isDesktop ? 20.0 : (isTablet ? 16.0 : 10.0);
                                  final cardWidth =
                                      (constraints.maxWidth - (colCount - 1) * spacing) / colCount;

                                  return Wrap(
                                    spacing: spacing,
                                    runSpacing: spacing,
                                    children: filteredProducts.map((p) {
                                      return SizedBox(
                                        width: cardWidth,
                                        child: ProductCard(
                                          product: p,
                                          isCompact: isMobile,
                                        ),
                                      );
                                    }).toList(),
                                  );
                                },
                              ),
                          ],
                        ),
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

  Widget _buildAppCatalogHeader(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    int productCount,
  ) {
    return Container(
      width: double.infinity,
      color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Live Search Input Box
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              border: Border.all(
                color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
              ),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (val) => appState.setSearchQuery(val),
              style: TextStyle(
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                fontSize: 14,
              ),
              decoration: InputDecoration(
                hintText: isAm ? 'ሲሚንቶ፣ ፌሮ፣ ቆርቆሮ ይፈልጉ...' : 'Search cement, steel, roofing...',
                hintStyle: TextStyle(
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  fontSize: 13,
                ),
                prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.redPrimary),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          appState.setSearchQuery('');
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Horizontal Category Filter Pills
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _appCategoryPill(
                  context,
                  label: appState.tr('catAll'),
                  isSelected: appState.selectedCategoryId == null,
                  onTap: () => appState.setSelectedCategory(null),
                  isDark: isDark,
                ),
                const SizedBox(width: 8),
                ...ProductRepository.categories.map((c) {
                  final isSelected = appState.selectedCategoryId == c.id;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _appCategoryPill(
                      context,
                      label: c.getName(appState.currentLanguage),
                      isSelected: isSelected,
                      onTap: () => appState.setSelectedCategory(isSelected ? null : c.id),
                      isDark: isDark,
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Result Count and Filter & Sort Trigger
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  isAm ? '$productCount እቃዎች ተገኝተዋል' : '$productCount materials available',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () => _openMobileFilterSheet(context, appState),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : Colors.white,
                    border: Border.all(
                      color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.tune, size: 14, color: AppColors.redPrimary),
                      const SizedBox(width: 6),
                      Text(
                        isAm ? 'ማጣሪያ / አቀማመጥ' : 'Filter & Sort',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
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
    );
  }

  Widget _appCategoryPill(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.redPrimary
              : (isDark ? AppColors.darkCard : Colors.white),
          border: Border.all(
            color: isSelected
                ? AppColors.redPrimary
                : (isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected
                ? Colors.white
                : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
          ),
        ),
      ),
    );
  }

  Widget _vatSelector(BuildContext context, AppState appState, bool isDark, bool isAm) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isAm ? 'የታክስ (VAT) ምርጫ' : 'VAT OPTION',
          style: AppTheme.headingFont(
            context,
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
            color: AppColors.redPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          isAm ? 'ዋጋዎች ከ VAT ጋር ወይስ ያለ VAT?' : 'Include 15% VAT in prices?',
          style: TextStyle(
            fontSize: 12,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => appState.setPricesWithVat(false),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                  decoration: BoxDecoration(
                    color: !appState.pricesWithVat
                        ? AppColors.redPrimary
                        : (isDark ? AppColors.darkCard : Colors.white),
                    border: Border.all(
                      color: !appState.pricesWithVat
                          ? AppColors.redPrimary
                          : (isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      isAm ? 'ያለ VAT (መደበኛ)' : 'Without VAT',
                      style: TextStyle(
                        fontSize: 11.5,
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
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                  decoration: BoxDecoration(
                    color: appState.pricesWithVat
                        ? AppColors.redPrimary
                        : (isDark ? AppColors.darkCard : Colors.white),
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
                        fontSize: 11.5,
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
    );
  }

  Widget _filterSidebar(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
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
                isAm ? 'ማጣሪያዎች' : 'FILTERS',
                style: AppTheme.headingFont(
                  context,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                  color: AppColors.redPrimary,
                ),
              ),
              InkWell(
                onTap: () {
                  _searchController.clear();
                  appState.clearFilters();
                },
                child: Text(
                  appState.tr('clearFilters'),
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 20),

          _vatSelector(context, appState, isDark, isAm),
          const SizedBox(height: 20),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 20),

          // Category List
          Text(
            appState.tr('filterByCategory'),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          _categoryFilterTile(context, null, appState.tr('catAll'), appState, isDark),
          ...ProductRepository.categories.map((c) {
            return _categoryFilterTile(
              context,
              c.id,
              c.getName(appState.currentLanguage),
              appState,
              isDark,
            );
          }),

          const SizedBox(height: 24),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 20),

          // Price range
          Text(
            appState.tr('filterByPrice'),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          RangeSlider(
            values: RangeValues(appState.minPrice, appState.maxPrice),
            min: 0,
            max: 500000,
            divisions: 50,
            activeColor: AppColors.redPrimary,
            inactiveColor: isDark ? AppColors.darkBorderLight : Colors.grey.shade300,
            onChanged: (vals) {
              appState.setPriceRange(vals.start, vals.end);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${NumberFormat.compact().format(appState.minPrice)} ETB',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              Text(
                '${NumberFormat.compact().format(appState.maxPrice)} ETB',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _categoryFilterTile(
    BuildContext context,
    String? catId,
    String label,
    AppState appState,
    bool isDark,
  ) {
    final isSelected = appState.selectedCategoryId == catId;

    return InkWell(
      onTap: () => appState.setSelectedCategory(catId),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.redPrimary : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? AppColors.redPrimary
                      : (isDark ? AppColors.darkBorderLight : Colors.grey),
                  width: 1.5,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected
                      ? AppColors.redPrimary
                      : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sortDropdown(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: appState.sortBy,
          dropdownColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.redPrimary),
          items: [
            DropdownMenuItem(
              value: 'featured',
              child: Text(appState.tr('sortFeatured'), style: const TextStyle(fontSize: 13)),
            ),
            DropdownMenuItem(
              value: 'price_asc',
              child: Text(appState.tr('sortPriceAsc'), style: const TextStyle(fontSize: 13)),
            ),
            DropdownMenuItem(
              value: 'price_desc',
              child: Text(appState.tr('sortPriceDesc'), style: const TextStyle(fontSize: 13)),
            ),
            DropdownMenuItem(
              value: 'rating',
              child: Text(appState.tr('sortRating'), style: const TextStyle(fontSize: 13)),
            ),
          ],
          onChanged: (val) {
            if (val != null) appState.setSortBy(val);
          },
        ),
      ),
    );
  }

  Widget _emptyState(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 54, color: AppColors.redPrimary),
          const SizedBox(height: 18),
          Text(
            appState.tr('catalogEmpty'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              _searchController.clear();
              appState.clearFilters();
            },
            child: Text(appState.tr('clearFilters')),
          ),
        ],
      ),
    );
  }

  void _openMobileFilterSheet(BuildContext context, AppState appState) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return SafeArea(
              child: Container(
                padding: const EdgeInsets.all(24),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            appState.isAmharic ? 'ማጣሪያዎች' : 'FILTERS',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.redPrimary,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.of(ctx).pop(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _vatSelector(context, appState, appState.isDarkMode, appState.isAmharic),
                      const SizedBox(height: 24),
                      Divider(color: appState.isDarkMode ? AppColors.darkBorder : AppColors.lightBorder),
                      const SizedBox(height: 24),
                      Text(
                        appState.tr('filterByCategory'),
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                      _categoryFilterTile(
                        context,
                        null,
                        appState.tr('catAll'),
                        appState,
                        appState.isDarkMode,
                      ),
                      ...ProductRepository.categories.map((c) {
                        return _categoryFilterTile(
                          context,
                          c.id,
                          c.getName(appState.currentLanguage),
                          appState,
                          appState.isDarkMode,
                        );
                      }),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: Text(appState.isAmharic ? 'ውጤቶችን አሳይ' : 'Apply Filters'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
