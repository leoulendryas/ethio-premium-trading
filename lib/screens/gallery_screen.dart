import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/section_heading.dart';

class GalleryPhoto {
  final String assetPath;
  final String titleEn;
  final String titleAm;
  final String categoryEn;
  final String categoryAm;
  final String categoryKey; // 'warehouse', 'fleet', 'materials'
  final String descriptionEn;
  final String descriptionAm;
  final bool isSpotlight;

  const GalleryPhoto({
    required this.assetPath,
    required this.titleEn,
    required this.titleAm,
    required this.categoryEn,
    required this.categoryAm,
    required this.categoryKey,
    required this.descriptionEn,
    required this.descriptionAm,
    this.isSpotlight = false,
  });
}

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _selectedCategory = 'all';

  // 14 Operational Photos - first-gallery.PNG is strictly first
  static const List<GalleryPhoto> _photos = [
    GalleryPhoto(
      assetPath: 'assets/images/gallery/first-gallery.PNG',
      titleEn: 'Main Warehouse & Distribution Center',
      titleAm: 'ዋና መጋዘን እና የስርጭት ማዕከል',
      categoryEn: 'Warehouse & Operations',
      categoryAm: 'መጋዘን እና ስራዎች',
      categoryKey: 'warehouse',
      descriptionEn:
          'Flagship central stockyard staging EGA roofing, reinforcement rebar, and structural steel for nationwide distribution.',
      descriptionAm:
          'የኢጂኤ ጣሪያ ቆርቆሮ፣ ፌሮ እና መዋቅራዊ ብረቶችን ለመላው ኢትዮጵያ ለማሰራጨት የተዘጋጀ ዋና የመጋዘን ግቢ።',
      isSpotlight: true,
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9687.PNG',
      titleEn: 'High-Grade Material Stockpile',
      titleAm: 'ከፍተኛ ጥራት ያለው የግንባታ ክምችት',
      categoryEn: 'Structural Materials',
      categoryAm: 'የመዋቅር እቃዎች',
      categoryKey: 'materials',
      descriptionEn:
          'Certified prime-grade construction supplies organized for immediate contractor pickup and dispatch.',
      descriptionAm:
          'ለኮንትራክተሮች ፈጣን ርክክብ እና ጭነት የተደራጀ የተረጋገጠ ጥራት ያለው የግንባታ እቃዎች ክምችት።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9688.PNG',
      titleEn: 'Site Delivery Fleet & Logistics',
      titleAm: 'የትራንስፖርት መኪኖች እና ስርጭት',
      categoryEn: 'Fleet & Dispatch',
      categoryAm: 'ትራንስፖርት እና ጭነት',
      categoryKey: 'fleet',
      descriptionEn:
          'Heavy commercial logistics fleet executing direct job-site deliveries across Addis Ababa and regional zones.',
      descriptionAm:
          'በአዲስ አበባ እና በክልሎች ቀጥታ ወደ ሳይት የሚያጓጉዙ ከባድ የትራንስፖርት መኪኖች።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9689.PNG',
      titleEn: 'Factory Direct Supply Inventory',
      titleAm: 'የፋብሪካ ቀጥታ አቅርቦት ክምችት',
      categoryEn: 'Warehouse & Operations',
      categoryAm: 'መጋዘን እና ስራዎች',
      categoryKey: 'warehouse',
      descriptionEn:
          'Continuous inventory replenishments directly from prime Ethiopian and international manufacturing partners.',
      descriptionAm:
          'ከቀዳሚ የሀገር ውስጥና የውጭ ፋብሪካዎች በቀጥታ የሚገቡ ቀጣይነት ያላቸው የግንባታ እቃዎች ክምችት።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9690.PNG',
      titleEn: 'Certified Quality Batch Inspection',
      titleAm: 'የጥራት ቁጥጥር እና ፍተሻ',
      categoryEn: 'Structural Materials',
      categoryAm: 'የመዋቅር እቃዎች',
      categoryKey: 'materials',
      descriptionEn:
          'Rigorous on-site quality assurance verifying material gauge, coating thickness, and structural integrity.',
      descriptionAm:
          'የብረት ውፍረት፣ የገሊቫናይዝድ ሽፋን እና አጠቃላይ የጥራት ደረጃን በሳይት ላይ የማረጋገጥ ስራ።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9691.PNG',
      titleEn: 'Heavy Commercial Crane Loading',
      titleAm: 'የከባድ መኪና ጭነት እና ክሬን',
      categoryEn: 'Fleet & Dispatch',
      categoryAm: 'ትራንስፖርት እና ጭነት',
      categoryKey: 'fleet',
      descriptionEn:
          'Safe and efficient mechanical crane offloading and rigging of high-tonnage structural bundles.',
      descriptionAm:
          'ከባድ ሸክሞችንና የፌሮ ጥቅሎችን በዘመናዊ ክሬን የመጫን እና የማውረድ ስራ።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9692.PNG',
      titleEn: 'Job Site Direct Unloading',
      titleAm: 'ቀጥታ ወደ ግንባታ ሳይት ማውረድ',
      categoryEn: 'Fleet & Dispatch',
      categoryAm: 'ትራንስፖርት እና ጭነት',
      categoryKey: 'fleet',
      descriptionEn:
          'Direct delivery precision ensuring heavy building materials are placed exactly where project crews need them.',
      descriptionAm:
          'የግንባታ ባለሙያዎች በሚፈልጉበት ትክክለኛ የሳይት ቦታ ላይ እቃዎችን በጥንቃቄ የማስቀመጥ አገልግሎት።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9693.PNG',
      titleEn: 'Pre-Engineered Material Stacking',
      titleAm: 'የተደራጀ የክምችት አያያዝ',
      categoryEn: 'Warehouse & Operations',
      categoryAm: 'መጋዘን እና ስራዎች',
      categoryKey: 'warehouse',
      descriptionEn:
          'Weather-protected storage facilities keeping sheet roofing and structural sections in flawless condition.',
      descriptionAm:
          'የቆርቆሮና የብረት ውጤቶች ጥራታቸው ሳይዛነፍ የሚጠበቁበት ዘመናዊና የተከለለ የመጋዘን አያያዝ።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9694.PNG',
      titleEn: 'Reinforcement & Structural Sections',
      titleAm: 'የፌሮ እና መዋቅራዊ ብረቶች',
      categoryEn: 'Structural Materials',
      categoryAm: 'የመዋቅር እቃዎች',
      categoryKey: 'materials',
      descriptionEn:
          'Full-range deformed rebar and hollow steel sections prepared to civil engineering specifications.',
      descriptionAm:
          'በተሟላ የዲያሜትር መጠን የተዘጋጁ የፌሮ ብረት እና ቱቦላሬ መዋቅራዊ ብረቶች።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9695.PNG',
      titleEn: 'Bulk Dispatch & Logistics Staging',
      titleAm: 'የጅምላ ስርጭት ዝግጅት',
      categoryEn: 'Fleet & Dispatch',
      categoryAm: 'ትራንስፖርት እና ጭነት',
      categoryKey: 'fleet',
      descriptionEn:
          'Simultaneous multi-truck loading handling multi-ton orders for commercial building developments.',
      descriptionAm:
          'ለትላልቅ የንግድና የመኖሪያ ሕንፃ ፕሮጀክቶች የሚላኩ የጅምላ ጭነቶች አስተማማኝ ዝግጅት።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9696.PNG',
      titleEn: 'Depot Stock & Material Handling',
      titleAm: 'የመጋዘን አያያዝ እና ዝውውር',
      categoryEn: 'Warehouse & Operations',
      categoryAm: 'መጋዘን እና ስራዎች',
      categoryKey: 'warehouse',
      descriptionEn:
          'Systematic inventory control guaranteeing consistent supply availability for building contractors.',
      descriptionAm:
          'ለኮንትራክተሮች ያልተቋረጠ የግንባታ አቅርቦት የሚያረጋግጥ የተደራጀ የመጋዘን ክትትል።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9697.PNG',
      titleEn: 'Architectural Supply Verification',
      titleAm: 'የግንባታ እቃዎች ልኬት እና ፍተሻ',
      categoryEn: 'Structural Materials',
      categoryAm: 'የመዋቅር እቃዎች',
      categoryKey: 'materials',
      descriptionEn:
          'Precise dimension checking and bundle tagging for seamless handover at the delivery site.',
      descriptionAm:
          'በሳይት ርክክብ ወቅት ግልጽነትና ፍጥነት እንዲኖር የሚደረግ ትክክለኛ የልኬት ፍተሻ።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9698.PNG',
      titleEn: 'Express Contractor Dispatch Hub',
      titleAm: 'ለኮንትራክተሮች ፈጣን ስርጭት',
      categoryEn: 'Fleet & Dispatch',
      categoryAm: 'ትራንስፖርት እና ጭነት',
      categoryKey: 'fleet',
      descriptionEn:
          'Quick-turnaround commercial staging enabling contractors to maintain rapid project momentum.',
      descriptionAm:
          'የግንባታ ጊዜ እንዳይባክን የሚያደርግ ፈጣን የጭነትና የትራንስፖርት ማዕከል አገልግሎት።',
    ),
    GalleryPhoto(
      assetPath: 'assets/images/gallery/IMG_9699.PNG',
      titleEn: 'Depot Yard Operations',
      titleAm: 'የዲፖ ግቢ አጠቃላይ ስራዎች',
      categoryEn: 'Warehouse & Operations',
      categoryAm: 'መጋዘን እና ስራዎች',
      categoryKey: 'warehouse',
      descriptionEn:
          'Heavy infrastructure capacity handling thousands of quintals and tons of premium building supplies weekly.',
      descriptionAm:
          'በየሳምንቱ በሺህዎች የሚቆጠሩ ኩንታሎችንና ቶኖችን የሚያስተናግድ ሰፊ የመጋዘን አቅም።',
    ),
  ];

  List<GalleryPhoto> get _filteredPhotos {
    if (_selectedCategory == 'all') return _photos;
    return _photos.where((p) => p.categoryKey == _selectedCategory).toList();
  }

  void _openLightbox(int initialIndex) {
    final activeList = _filteredPhotos;
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.94),
      builder: (ctx) => _GalleryLightboxDialog(
        photos: activeList,
        initialIndex: initialIndex.clamp(0, activeList.length - 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1100;
    final isTablet = screenWidth >= 640 && screenWidth < 1100;
    final isApp = appState.isMobileAppMode;

    final horizontalPadding = screenWidth > 1200
        ? 60.0
        : (screenWidth > 600 ? 32.0 : (isApp ? 14.0 : 18.0));

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'የስራዎችና የጭነት ጋለሪ' : 'Operations & Fleet Gallery',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/gallery'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/gallery'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ==========================================
            // 1. HERO HEADER (Website only)
            // ==========================================
            if (!isApp)
              _buildHeroHeader(context, appState, isDark, isAm, screenWidth, horizontalPadding),

            // ==========================================
            // 2. SPOTLIGHT SHOWCASE (first-gallery.PNG)
            // ==========================================
            _buildSpotlightShowcase(context, appState, isDark, isAm, screenWidth, horizontalPadding),

            // ==========================================
            // 3. CATEGORY FILTER CHIPS
            // ==========================================
            _buildFilterTabs(context, appState, isDark, isAm, horizontalPadding),

            // ==========================================
            // 4. PHOTO GRID
            // ==========================================
            _buildPhotoGrid(context, appState, isDark, isAm, screenWidth, horizontalPadding, isDesktop, isTablet),

            // ==========================================
            // 5. CALL TO ACTION BANNER
            // ==========================================
            _buildCtaBanner(context, appState, isDark, isAm, screenWidth, horizontalPadding),

            // ==========================================
            // 6. FOOTER
            // ==========================================
            if (!isApp)
              const AppFooter()
            else
              const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 1. Hero Header
  // ---------------------------------------------------------------------------
  Widget _buildHeroHeader(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double screenWidth,
    double horizontalPadding,
  ) {
    return Container(
      width: double.infinity,
      color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: screenWidth > 600 ? 48 : 36,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Architectural Red Badge
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 4,
                    height: 18,
                    color: AppColors.redPrimary,
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.redPrimary.withValues(alpha: 0.12),
                      border: Border.all(color: AppColors.redPrimary.withValues(alpha: 0.4)),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      appState.tr('galleryBadge'),
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        color: AppColors.redPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Title
              Text(
                appState.tr('galleryTitle'),
                style: AppTheme.headingFont(
                  context,
                  fontSize: screenWidth > 768 ? 36 : 28,
                  fontWeight: FontWeight.w900,
                  color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                  isAmharic: isAm,
                  letterSpacing: isAm ? 0 : -0.8,
                ),
              ),
              const SizedBox(height: 10),

              // Subtitle
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Text(
                  appState.tr('gallerySubtitle'),
                  style: TextStyle(
                    fontSize: screenWidth > 768 ? 16 : 14.5,
                    height: 1.6,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Metric / Feature Badges
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: [
                  _metricPill(
                    icon: Icons.photo_library_outlined,
                    label: isAm ? '14 የሥራ ፎቶዎች' : '14 Operational Photos',
                    isDark: isDark,
                  ),
                  _metricPill(
                    icon: Icons.local_shipping_outlined,
                    label: isAm ? 'ቀጥታ ሳይት አቅርቦት' : 'Direct Job Site Supply',
                    isDark: isDark,
                  ),
                  _metricPill(
                    icon: Icons.warehouse_outlined,
                    label: isAm ? 'ሰፊ የመጋዘን ክምችት' : 'Large Depot Warehouses',
                    isDark: isDark,
                  ),
                  _metricPill(
                    icon: Icons.verified_outlined,
                    label: isAm ? '100% የተረጋገጠ ጥራት' : '100% Verified Quality',
                    isDark: isDark,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _metricPill({
    required IconData icon,
    required String label,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.lightSurface,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.redPrimary),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 2. Spotlight Showcase (first-gallery.PNG)
  // ---------------------------------------------------------------------------
  Widget _buildSpotlightShowcase(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double screenWidth,
    double horizontalPadding,
  ) {
    final firstPhoto = _photos.first; // strictly first-gallery.PNG

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1140),
        padding: EdgeInsets.fromLTRB(horizontalPadding, 36, horizontalPadding, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(
              title: isAm ? 'ዋና ማሳያ ፎቶ' : 'Featured Spotlight',
              subtitle: isAm
                  ? 'የኢትዮ ፕሪሚየም ትሬዲንግ ዋና የስርጭት ማዕከል እና የሳይት አቅርቦት ስራዎች'
                  : 'Central distribution logistics and active site delivery preparations in Addis Ababa',
              isAmharic: isAm,
              isDark: isDark,
            ),
            InkWell(
              onTap: () => _openLightbox(0),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightCard,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Image container with 16:9 or 21:9 banner ratio
                    Stack(
                      children: [
                        AspectRatio(
                          aspectRatio: screenWidth > 768 ? 16 / 9 : 4 / 3,
                          child: Image.asset(
                            firstPhoto.assetPath,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        // Dark gradient overlay for text readability
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.1),
                                  Colors.black.withValues(alpha: 0.75),
                                ],
                                stops: const [0.4, 0.7, 1.0],
                              ),
                            ),
                          ),
                        ),
                        // Spotlight Badge top-left
                        Positioned(
                          top: 16,
                          left: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.redPrimary,
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.redPrimary.withValues(alpha: 0.4),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star, size: 14, color: Colors.white),
                                const SizedBox(width: 6),
                                Text(
                                  isAm ? 'ዋና የሥራ ማሳያ' : 'FLAGSHIP OPERATIONS',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Fullscreen hint button top-right
                        Positioned(
                          top: 16,
                          right: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.65),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.fullscreen, size: 16, color: Colors.white),
                                const SizedBox(width: 6),
                                Text(
                                  isAm ? 'በሙሉ ገጽ ይመልከቱ' : 'Click to Enlarge',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Bottom overlay content
                        Positioned(
                          left: 20,
                          right: 20,
                          bottom: 18,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isAm ? firstPhoto.categoryAm : firstPhoto.categoryEn,
                                style: const TextStyle(
                                  color: AppColors.redPrimary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.1,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                isAm ? firstPhoto.titleAm : firstPhoto.titleEn,
                                style: AppTheme.headingFont(
                                  context,
                                  fontSize: screenWidth > 768 ? 22 : 18,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  isAmharic: isAm,
                                ),
                              ),
                              if (screenWidth > 600) ...[
                                const SizedBox(height: 6),
                                Text(
                                  isAm ? firstPhoto.descriptionAm : firstPhoto.descriptionEn,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    color: Colors.white.withValues(alpha: 0.88),
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 3. Category Filter Tabs
  // ---------------------------------------------------------------------------
  Widget _buildFilterTabs(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double horizontalPadding,
  ) {
    final categories = [
      {'key': 'all', 'labelEn': 'All Operations (${_photos.length})', 'labelAm': 'ሁሉም ፎቶዎች (${_photos.length})'},
      {'key': 'warehouse', 'labelEn': 'Warehouse & Stock', 'labelAm': 'መጋዘን እና ክምችት'},
      {'key': 'fleet', 'labelEn': 'Site Fleet & Delivery', 'labelAm': 'የትራንስፖርት መኪኖች'},
      {'key': 'materials', 'labelEn': 'Structural Materials', 'labelAm': 'የመዋቅር እቃዎች'},
    ];

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1140),
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isAm ? 'የጋለሪ ስብስቦች' : 'GALLERY ALBUM',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
                Text(
                  isAm
                      ? '${_filteredPhotos.length} ፎቶዎች ተገኝተዋል'
                      : 'Showing ${_filteredPhotos.length} photos',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.redPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((cat) {
                  final key = cat['key']!;
                  final label = isAm ? cat['labelAm']! : cat['labelEn']!;
                  final isSelected = _selectedCategory == key;

                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedCategory = key;
                        });
                      },
                      borderRadius: BorderRadius.circular(4),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.redPrimary
                              : (isDark ? AppColors.darkCard : AppColors.lightCard),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.redPrimary
                                : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          ),
                        ),
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                            color: isSelected
                                ? AppColors.pureWhite
                                : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Responsive Photo Grid
  // ---------------------------------------------------------------------------
  Widget _buildPhotoGrid(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double screenWidth,
    double horizontalPadding,
    bool isDesktop,
    bool isTablet,
  ) {
    final photos = _filteredPhotos;

    final crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1140),
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 12),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: photos.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 20,
            mainAxisSpacing: 22,
            childAspectRatio: screenWidth < 500 ? 0.95 : 0.88,
          ),
          itemBuilder: (context, index) {
            final photo = photos[index];
            return _GalleryCard(
              photo: photo,
              photoIndex: index + 1,
              isDark: isDark,
              isAm: isAm,
              onTap: () => _openLightbox(index),
            );
          },
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 5. Call to Action Banner
  // ---------------------------------------------------------------------------
  Widget _buildCtaBanner(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double screenWidth,
    double horizontalPadding,
  ) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1140),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: screenWidth > 600 ? 48 : 36,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: EdgeInsets.all(screenWidth > 768 ? 40 : 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 4, height: 20, color: AppColors.redPrimary),
                  const SizedBox(width: 10),
                  Text(
                    isAm ? 'አቅርቦት ይፈልጋሉ?' : 'READY FOR DIRECT SITE DELIVERY?',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                      color: AppColors.redPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                isAm
                    ? 'ትዕዛዝዎን ዛሬ ያረጋግጡ — በታማኝነት እስከ ግንባታ ሳይትዎ እናደርሳለን'
                    : 'Partner with Ethio Premium Trading for Fast, Verified Construction Materials',
                style: AppTheme.headingFont(
                  context,
                  fontSize: screenWidth > 768 ? 26 : 20,
                  fontWeight: FontWeight.w800,
                  color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                  isAmharic: isAm,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isAm
                    ? 'የኢጂኤ ጣሪያ ቆርቆሮ፣ የሕንፃ ብረት (ፌሮ)፣ ቱቦላሬ እና የፋብሪካ ሲሚንቶ በጅምላ ዋጋ በ24 ሰዓት ውስጥ ለሳይትዎ እናቀርባለን።'
                    : 'From deformed rebar and hollow structural steel to certified roofing sheets and direct factory cement — get instant proforma estimates and guaranteed site delivery.',
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.6,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              const SizedBox(height: 28),
              Wrap(
                spacing: 14,
                runSpacing: 12,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => Navigator.of(context).pushNamed('/quote'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redPrimary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    icon: const Icon(Icons.request_quote_outlined, size: 18),
                    label: Text(
                      appState.tr('ctaRequestQuote'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pushNamed('/products'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      side: BorderSide(
                        color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    icon: const Icon(Icons.grid_view_outlined, size: 18, color: AppColors.redPrimary),
                    label: Text(
                      appState.tr('ctaBrowseProducts'),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pushNamed('/branches'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      side: BorderSide(
                        color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    icon: const Icon(Icons.location_on_outlined, size: 18, color: AppColors.redPrimary),
                    label: Text(
                      appState.tr('navBranches'),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Gallery Card Widget with hover and elevation polish
// =============================================================================
class _GalleryCard extends StatefulWidget {
  final GalleryPhoto photo;
  final int photoIndex;
  final bool isDark;
  final bool isAm;
  final VoidCallback onTap;

  const _GalleryCard({
    required this.photo,
    required this.photoIndex,
    required this.isDark,
    required this.isAm,
    required this.onTap,
  });

  @override
  State<_GalleryCard> createState() => _GalleryCardState();
}

class _GalleryCardState extends State<_GalleryCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final photo = widget.photo;
    final isDark = widget.isDark;
    final isAm = widget.isAm;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(6),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: _isHovered
                  ? AppColors.redPrimary
                  : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
              width: _isHovered ? 1.8 : 1.0,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.redPrimary.withValues(alpha: 0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image with index badge and hover zoom indicator
              Expanded(
                flex: 6,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        photo.assetPath,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Index badge top-left
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(3),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                        ),
                        child: Text(
                          '#${widget.photoIndex.toString().padLeft(2, '0')}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                    // Hover expand icon
                    if (_isHovered)
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.redPrimary,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.redPrimary.withValues(alpha: 0.5),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.fullscreen,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Content Details
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            (isAm ? photo.categoryAm : photo.categoryEn).toUpperCase(),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.redPrimary,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            isAm ? photo.titleAm : photo.titleEn,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.headingFont(
                              context,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                              isAmharic: isAm,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isAm ? 'ለማጉላት ይጫኑ' : 'Click to inspect',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: isDark ? AppColors.textDimDark : AppColors.lightTextSecondary,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward,
                            size: 14,
                            color: _isHovered ? AppColors.redPrimary : (isDark ? AppColors.textDimDark : AppColors.lightTextSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Fullscreen Interactive Lightbox Dialog
// =============================================================================
class _GalleryLightboxDialog extends StatefulWidget {
  final List<GalleryPhoto> photos;
  final int initialIndex;

  const _GalleryLightboxDialog({
    required this.photos,
    required this.initialIndex,
  });

  @override
  State<_GalleryLightboxDialog> createState() => _GalleryLightboxDialogState();
}

class _GalleryLightboxDialogState extends State<_GalleryLightboxDialog> {
  late int _currentIndex;
  late final PageController _pageController;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _nextPhoto() {
    if (_currentIndex < widget.photos.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    }
  }

  void _prevPhoto() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    }
  }

  void _jumpToPhoto(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isAm = appState.isAmharic;
    final currentPhoto = widget.photos[_currentIndex];
    final screenWidth = MediaQuery.of(context).size.width;

    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
            _nextPhoto();
            return KeyEventResult.handled;
          } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
            _prevPhoto();
            return KeyEventResult.handled;
          } else if (event.logicalKey == LogicalKeyboardKey.escape) {
            Navigator.of(context).pop();
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            // Black backdrop
            Positioned.fill(
              child: Container(color: Colors.black.withValues(alpha: 0.95)),
            ),

            // Main Interactive Page View
            Positioned.fill(
              child: Column(
                children: [
                  // Top Toolbar
                  SafeArea(
                    bottom: false,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      color: Colors.black.withValues(alpha: 0.6),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.redPrimary,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: Text(
                              '${_currentIndex + 1} / ${widget.photos.length}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  isAm ? currentPhoto.titleAm : currentPhoto.titleEn,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  isAm ? currentPhoto.categoryAm : currentPhoto.categoryEn,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white.withValues(alpha: 0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Close Button
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.white, size: 26),
                            tooltip: isAm ? 'ዝጋ (Esc)' : 'Close (Esc)',
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Image Center Stage
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PageView.builder(
                          controller: _pageController,
                          itemCount: widget.photos.length,
                          onPageChanged: (idx) {
                            setState(() => _currentIndex = idx);
                          },
                          itemBuilder: (context, index) {
                            final p = widget.photos[index];
                            return InteractiveViewer(
                              minScale: 0.8,
                              maxScale: 4.0,
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Image.asset(
                                    p.assetPath,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        // Left Arrow
                        if (_currentIndex > 0)
                          Positioned(
                            left: 16,
                            child: IconButton(
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.black.withValues(alpha: 0.6),
                                padding: const EdgeInsets.all(12),
                              ),
                              icon: const Icon(Icons.chevron_left, color: Colors.white, size: 34),
                              onPressed: _prevPhoto,
                            ),
                          ),

                        // Right Arrow
                        if (_currentIndex < widget.photos.length - 1)
                          Positioned(
                            right: 16,
                            child: IconButton(
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.black.withValues(alpha: 0.6),
                                padding: const EdgeInsets.all(12),
                              ),
                              icon: const Icon(Icons.chevron_right, color: Colors.white, size: 34),
                              onPressed: _nextPhoto,
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Bottom Thumbnail Strip
                  SafeArea(
                    top: false,
                    child: Container(
                      height: screenWidth > 600 ? 90 : 70,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: Colors.black.withValues(alpha: 0.8),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: widget.photos.length,
                        itemBuilder: (context, idx) {
                          final p = widget.photos[idx];
                          final isSelected = idx == _currentIndex;

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: InkWell(
                              onTap: () => _jumpToPhoto(idx),
                              child: Container(
                                width: screenWidth > 600 ? 90 : 66,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: isSelected ? AppColors.redPrimary : Colors.transparent,
                                    width: 2.5,
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Image.asset(
                                  p.assetPath,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
