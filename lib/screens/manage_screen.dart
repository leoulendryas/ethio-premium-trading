import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/product.dart';
import '../providers/app_state.dart';
import '../widgets/app_product_image.dart';
import '../widgets/verify_et_standalone_dialog.dart';

class ManageScreen extends StatefulWidget {
  const ManageScreen({super.key});

  @override
  State<ManageScreen> createState() => _ManageScreenState();
}

class _ManageScreenState extends State<ManageScreen> {
  static const String _sessionKey = 'ept_manager_session_v1';

  // Auth State
  bool _isLoadingAuth = true;
  bool _isLoggedIn = false;
  bool _obscurePassword = true;
  bool _rememberMe = true;
  String? _authError;

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Dashboard Filters & Search
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategoryFilter = 'all';
  String _selectedStockFilter = 'all'; // all, in_stock, out_of_stock
  String _sortBy = 'default'; // default, name_asc, price_asc, price_desc

  @override
  void initState() {
    super.initState();
    _checkExistingSession();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _checkExistingSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final hasSession = prefs.getBool(_sessionKey) ?? false;
      if (mounted) {
        setState(() {
          _isLoggedIn = hasSession;
          _isLoadingAuth = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoadingAuth = false);
      }
    }
  }

  Future<void> _handleLogin() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    final validUsernames = ['manager', 'admin', 'admin@ethiopremium.com', 'ethio'];
    final validPasswords = ['admin123', 'manager2026', 'ethio2026', 'admin'];

    if (validUsernames.contains(username.toLowerCase()) && validPasswords.contains(password)) {
      setState(() {
        _isLoggedIn = true;
        _authError = null;
      });

      if (_rememberMe) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_sessionKey, true);
      }
    } else {
      setState(() {
        _authError = 'Invalid credentials. Please verify your manager username and password.';
      });
    }
  }

  Future<void> _handleLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Logout'),
        content: const Text('Are you sure you want to end this manager session?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.redPrimary),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_sessionKey);
      if (mounted) {
        setState(() {
          _isLoggedIn = false;
          _usernameController.clear();
          _passwordController.clear();
          _authError = null;
        });
      }
    }
  }

  void _fillDemoCredentials() {
    setState(() {
      _usernameController.text = 'manager';
      _passwordController.text = 'admin123';
      _authError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingAuth) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.redPrimary),
        ),
      );
    }

    if (!_isLoggedIn) {
      return _buildLoginView();
    }

    return _buildDashboardView();
  }

  // =========================================================================
  // 1. MANAGER LOGIN GATE
  // =========================================================================
  Widget _buildLoginView() {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Return to Storefront',
          onPressed: () => Navigator.of(context).pushReplacementNamed('/'),
        ),
        title: Text(
          isAm ? 'ኢትዮ ፕሪሚየም ትሬዲንግ - መግቢያ' : 'Ethio Premium Trading — Internal Portal',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
          ),
        ),
        actions: [
          IconButton(
            tooltip: isDark ? 'Light Mode' : 'Dark Mode',
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            onPressed: () => appState.toggleTheme(),
          ),
          IconButton(
            tooltip: 'Language',
            icon: const Icon(Icons.language),
            onPressed: () => appState.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Badge & Icon
                    Center(
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: AppColors.redPrimary.withAlpha(25),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.redPrimary.withAlpha(80),
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.admin_panel_settings,
                          color: AppColors.redPrimary,
                          size: 32,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red.withAlpha(25),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.red.withAlpha(50)),
                        ),
                        child: const Text(
                          'RESTRICTED ACCESS • /MANAGE',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                            color: AppColors.redPrimary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      isAm ? 'የአስተዳዳሪ መግቢያ' : 'Manager Authentication',
                      textAlign: TextAlign.center,
                      style: AppTheme.headingFont(
                        context,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        isAmharic: isAm,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isAm
                          ? 'እባክዎ የምርት ዝርዝር እና የዋጋ ማስተካከያ ለማድረግ የአስተዳዳሪ መለያዎን ያስገቡ።'
                          : 'Enter your credentials to update inventory pricing, manage product listings, and access administrative tools.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Error display
                    if (_authError != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.withAlpha(25),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red.withAlpha(100)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.error_outline, color: Colors.red, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _authError!,
                                style: const TextStyle(fontSize: 12, color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Username Input
                    TextField(
                      controller: _usernameController,
                      decoration: InputDecoration(
                        labelText: isAm ? 'የተጠቃሚ ስም / ኢሜይል' : 'Username or Email',
                        hintText: 'manager',
                        prefixIcon: const Icon(Icons.person_outline, size: 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onSubmitted: (_) => _handleLogin(),
                    ),
                    const SizedBox(height: 16),

                    // Password Input
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: isAm ? 'የይለፍ ቃል' : 'Password',
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline, size: 20),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_off : Icons.visibility,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() => _obscurePassword = !_obscurePassword);
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onSubmitted: (_) => _handleLogin(),
                    ),
                    const SizedBox(height: 12),

                    // Remember me
                    Row(
                      children: [
                        Checkbox(
                          value: _rememberMe,
                          activeColor: AppColors.redPrimary,
                          onChanged: (val) {
                            setState(() => _rememberMe = val ?? true);
                          },
                        ),
                        Expanded(
                          child: Text(
                            isAm ? 'በዚህ ብሮውዘር ላይ አስታውሰኝ' : 'Remember session on this device',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Sign In Button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.redPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _handleLogin,
                      child: Text(
                        isAm ? 'ወደ አስተዳዳሪ ገጽ ግባ' : 'Access Manager Dashboard',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Quick Demo Credentials Chip
                    InkWell(
                      onTap: _fillDemoCredentials,
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.key, size: 14, color: AppColors.warning),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                'Quick Demo: user "manager" / pass "admin123" (click to autofill)',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Back to public store
                    Center(
                      child: TextButton.icon(
                        onPressed: () => Navigator.of(context).pushReplacementNamed('/'),
                        icon: const Icon(Icons.arrow_back, size: 16),
                        label: Text(
                          isAm ? 'ወደ መነሻ ገጽ ተመለስ' : 'Return to Customer Storefront',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================================
  // 2. MANAGER DASHBOARD VIEW
  // =========================================================================
  Widget _buildDashboardView() {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;

    // Filter products
    final allProducts = appState.allProducts;
    var filtered = allProducts.where((p) {
      // Category filter
      if (_selectedCategoryFilter != 'all' && p.categoryId != _selectedCategoryFilter) {
        return false;
      }
      // Stock filter
      if (_selectedStockFilter == 'in_stock' && !p.inStock) {
        return false;
      }
      if (_selectedStockFilter == 'out_of_stock' && p.inStock) {
        return false;
      }
      // Search filter
      final query = _searchController.text.trim().toLowerCase();
      if (query.isNotEmpty) {
        final matchEn = p.nameEn.toLowerCase().contains(query);
        final matchAm = p.nameAm.toLowerCase().contains(query);
        final matchId = p.id.toLowerCase().contains(query);
        final matchCat = p.categoryNameEn.toLowerCase().contains(query) ||
            p.categoryNameAm.toLowerCase().contains(query);
        return matchEn || matchAm || matchId || matchCat;
      }
      return true;
    }).toList();

    // Sort
    if (_sortBy == 'name_asc') {
      filtered.sort((a, b) => a.nameEn.compareTo(b.nameEn));
    } else if (_sortBy == 'price_asc') {
      filtered.sort((a, b) => a.priceEtb.compareTo(b.priceEtb));
    } else if (_sortBy == 'price_desc') {
      filtered.sort((a, b) => b.priceEtb.compareTo(a.priceEtb));
    }

    // Metrics
    final totalCount = allProducts.length;
    final inStockCount = allProducts.where((p) => p.inStock).length;
    final outOfStockCount = totalCount - inStockCount;
    final featuredCount = allProducts.where((p) => p.isFeatured).length;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        elevation: 1,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.redPrimary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(Icons.inventory_2, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isAm ? 'ኢትዮ ፕሪሚየም - የአስተዳዳሪ ፖርታል' : 'Ethio Premium Trading — Manager Portal',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isDesktop ? 16 : 14,
                      fontWeight: FontWeight.w800,
                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          'Live Product & Price Control (/manage)',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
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
        actions: [
          // PROMINENT VERIFY.ET BUTTON (MOVED FROM PUBLIC NAV)
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.redPrimary,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 14 : 10,
                vertical: 8,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => VerifyEtStandaloneDialog.show(context),
            icon: const Icon(Icons.verified, size: 18, color: Colors.white),
            label: Text(
              isDesktop
                  ? (isAm ? 'የባንክ ደረሰኝ አረጋግጥ (Verify.ET)' : 'Verify.ET Bank Tool')
                  : 'Verify.ET',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
          const SizedBox(width: 8),

          // View public catalog
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 12 : 8,
                vertical: 8,
              ),
              side: BorderSide(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            onPressed: () => Navigator.of(context).pushNamed('/products'),
            icon: const Icon(Icons.storefront, size: 16),
            label: Text(
              isDesktop ? (isAm ? 'ሱቅ እይ' : 'View Storefront') : 'Store',
              style: const TextStyle(fontSize: 12),
            ),
          ),
          const SizedBox(width: 8),

          // Theme toggle
          IconButton(
            tooltip: isDark ? 'Light Mode' : 'Dark Mode',
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, size: 20),
            onPressed: () => appState.toggleTheme(),
          ),

          // Language toggle
          IconButton(
            tooltip: 'Language',
            icon: const Icon(Icons.language, size: 20),
            onPressed: () => appState.toggleLanguage(),
          ),

          // Logout
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout, size: 20, color: AppColors.redPrimary),
            onPressed: _handleLogout,
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth > 1200 ? 40 : 16,
          vertical: 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Verify.ET Dedicated Operations Banner
            _buildVerifyEtCard(isDark, isAm),
            const SizedBox(height: 20),

            // Metrics Summary Row
            _buildMetricsBar(totalCount, inStockCount, outOfStockCount, featuredCount, isDark, isAm),
            const SizedBox(height: 24),

            // Controls & Filters Bar
            _buildFilterToolbar(appState, isDark, isAm),
            const SizedBox(height: 16),

            // Product List or Table
            Text(
              '${isAm ? "የምርቶች ዝርዝር" : "Product Inventory"} (${filtered.length} ${isAm ? "ምርቶች" : "items"})',
              style: AppTheme.headingFont(
                context,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                isAmharic: isAm,
              ),
            ),
            const SizedBox(height: 12),

            if (filtered.isEmpty)
              _buildEmptyState(isDark, isAm)
            else if (isDesktop)
              _buildDesktopProductTable(filtered, appState, isDark, isAm)
            else
              _buildMobileProductCards(filtered, appState, isDark, isAm),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // =========================================================================
  // VERIFY.ET DEDICATED CARD (FOR MANAGER OPERATIONS)
  // =========================================================================
  Widget _buildVerifyEtCard(bool isDark, bool isAm) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.redPrimary.withAlpha(80),
          width: 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.redPrimary.withAlpha(20),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.verified_user,
              color: AppColors.redPrimary,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      isAm ? 'የVerify.ET የባንክ ደረሰኝ ማረጋገጫ' : 'Verify.ET Bank Transfer Terminal',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.success.withAlpha(25),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'STAFF ONLY',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: AppColors.success,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  isAm
                      ? 'የደንበኞችን የባንክ ዝውውር ደረሰኞች (CBE, BOA, Telebirr, Awash, Dashen) ከመላኩ በፊት እዚህ ያረጋግጡ።'
                      : 'Moved to Manager Portal for staff-only access. Verify incoming customer bank deposit receipts and slips (CBE, Bank of Abyssinia, Telebirr, Awash, Dashen) before releasing materials.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.redPrimary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => VerifyEtStandaloneDialog.show(context),
            icon: const Icon(Icons.verified, size: 18),
            label: Text(
              isAm ? 'ደረሰኝ አረጋግጥ' : 'Open Verification Tool',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // METRICS STATS BAR
  // =========================================================================
  Widget _buildMetricsBar(int total, int inStock, int outOfStock, int featured, bool isDark, bool isAm) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxWidth < 700;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _metricItem(
              label: isAm ? 'ጠቅላላ ምርቶች' : 'Total Listed',
              value: '$total',
              icon: Icons.list_alt,
              color: AppColors.info,
              isDark: isDark,
              width: isSmall ? (constraints.maxWidth - 12) / 2 : 180,
            ),
            _metricItem(
              label: isAm ? 'በስቶክ ያለ' : 'In Stock',
              value: '$inStock',
              icon: Icons.check_circle_outline,
              color: AppColors.success,
              isDark: isDark,
              width: isSmall ? (constraints.maxWidth - 12) / 2 : 180,
            ),
            _metricItem(
              label: isAm ? 'የተጠናቀቀ' : 'Out of Stock',
              value: '$outOfStock',
              icon: Icons.highlight_off,
              color: outOfStock > 0 ? AppColors.warning : AppColors.textMutedDark,
              isDark: isDark,
              width: isSmall ? (constraints.maxWidth - 12) / 2 : 180,
            ),
            _metricItem(
              label: isAm ? 'ተመራጭ' : 'Featured Items',
              value: '$featured',
              icon: Icons.star_border,
              color: AppColors.starGold,
              isDark: isDark,
              width: isSmall ? (constraints.maxWidth - 12) / 2 : 180,
            ),
          ],
        );
      },
    );
  }

  Widget _metricItem({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    required bool isDark,
    required double width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withAlpha(25),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // FILTER TOOLBAR
  // =========================================================================
  Widget _buildFilterToolbar(AppState appState, bool isDark, bool isAm) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // Search input
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 300, minWidth: 200),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: isAm ? 'በስም ወይም በአይነት ፈልግ...' : 'Search products...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 16),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),

              // Category dropdown
              DropdownButton<String>(
                value: _selectedCategoryFilter,
                underline: const SizedBox(),
                items: [
                  DropdownMenuItem(value: 'all', child: Text(isAm ? 'ሁሉም ምድቦች' : 'All Categories')),
                  DropdownMenuItem(value: 'roofing', child: Text(isAm ? 'የጣሪያ ቆርቆሮ' : 'Roofing Sheets & Tiles')),
                  DropdownMenuItem(value: 'structural-steel', child: Text(isAm ? 'ቱቦላሬ ብረት' : 'Structural Steel')),
                  DropdownMenuItem(value: 'rebar', child: Text(isAm ? 'ፌሮ ብረት' : 'Rebar')),
                  DropdownMenuItem(value: 'cement', child: Text(isAm ? 'ሲሚንቶ' : 'Cement')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _selectedCategoryFilter = val);
                },
              ),

              // Stock dropdown
              DropdownButton<String>(
                value: _selectedStockFilter,
                underline: const SizedBox(),
                items: [
                  DropdownMenuItem(value: 'all', child: Text(isAm ? 'ሁሉም ስቶክ' : 'All Stock Status')),
                  DropdownMenuItem(value: 'in_stock', child: Text(isAm ? 'በስቶክ ያለ ብቻ' : 'In Stock Only')),
                  DropdownMenuItem(value: 'out_of_stock', child: Text(isAm ? 'ያለቀ ብቻ' : 'Out of Stock Only')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _selectedStockFilter = val);
                },
              ),

              // Sort dropdown
              DropdownButton<String>(
                value: _sortBy,
                underline: const SizedBox(),
                items: [
                  DropdownMenuItem(value: 'default', child: Text(isAm ? 'መደበኛ ተራ' : 'Default Order')),
                  DropdownMenuItem(value: 'name_asc', child: Text(isAm ? 'በስም (A-Z)' : 'Name (A-Z)')),
                  DropdownMenuItem(value: 'price_asc', child: Text(isAm ? 'ዋጋ (ከዝቅተኛ)' : 'Price: Low to High')),
                  DropdownMenuItem(value: 'price_desc', child: Text(isAm ? 'ዋጋ (ከከፍተኛ)' : 'Price: High to Low')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _sortBy = val);
                },
              ),

              // Add Product Button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.redPrimary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => _showAddProductDialog(appState, isAm),
                icon: const Icon(Icons.add, size: 18),
                label: Text(
                  isAm ? 'አዲስ ምርት ጨምር' : '+ Add New Product',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),

              // Reset to Defaults Button
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => _confirmResetDefaults(appState, isAm),
                icon: const Icon(Icons.restore, size: 16),
                label: Text(
                  isAm ? 'ወደ መጀመሪያው መልስ' : 'Reset Defaults',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // DESKTOP PRODUCT DATA TABLE
  // =========================================================================
  Widget _buildDesktopProductTable(
    List<Product> products,
    AppState appState,
    bool isDark,
    bool isAm,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 1000),
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(
                isDark ? AppColors.darkCard : AppColors.lightBackground,
              ),
              dataRowMinHeight: 64,
              dataRowMaxHeight: 72,
              columns: [
                const DataColumn(label: Text('Preview', style: TextStyle(fontWeight: FontWeight.w700))),
                DataColumn(label: Text(isAm ? 'የምርት ስም' : 'Product Name', style: const TextStyle(fontWeight: FontWeight.w700))),
                DataColumn(label: Text(isAm ? 'ምድብ' : 'Category', style: const TextStyle(fontWeight: FontWeight.w700))),
                DataColumn(label: Text(isAm ? 'ዋጋ (ETB)' : 'Price (ETB)', style: const TextStyle(fontWeight: FontWeight.w700))),
                DataColumn(label: Text(isAm ? 'ቅናሽ (%)' : 'Discount (%)', style: const TextStyle(fontWeight: FontWeight.w700))),
                DataColumn(label: Text(isAm ? 'ስቶክ ሁኔታ' : 'Stock Status', style: const TextStyle(fontWeight: FontWeight.w700))),
                const DataColumn(label: Text('Featured', style: TextStyle(fontWeight: FontWeight.w700))),
                DataColumn(label: Text(isAm ? 'እርምጃዎች' : 'Actions', style: const TextStyle(fontWeight: FontWeight.w700))),
              ],
              rows: products.map((product) {
                return DataRow(
                  cells: [
                    // Preview Thumbnail
                    DataCell(
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            product.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => const Icon(
                              Icons.construction,
                              size: 20,
                              color: AppColors.redPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Name EN & AM
                    DataCell(
                      SizedBox(
                        width: 250,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.nameEn,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                            ),
                            Text(
                              product.nameAm,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                              ),
                            ),
                            Text(
                              'ID: ${product.id}',
                              style: const TextStyle(fontSize: 10, color: AppColors.redPrimary),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Category
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(product.categoryId).withAlpha(25),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: _getCategoryColor(product.categoryId).withAlpha(60),
                          ),
                        ),
                        child: Text(
                          isAm ? product.categoryNameAm : product.categoryNameEn,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _getCategoryColor(product.categoryId),
                          ),
                        ),
                      ),
                    ),

                    // Price (ETB) with Quick Edit button
                    DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (product.hasDiscount) ...[
                                Text(
                                  '${product.discountedPriceEtb.toStringAsFixed(product.discountedPriceEtb.truncateToDouble() == product.discountedPriceEtb ? 0 : 2)} ETB',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                    color: AppColors.redPrimary,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '${product.priceEtb.toStringAsFixed(product.priceEtb.truncateToDouble() == product.priceEtb ? 0 : 2)} ETB',
                                      style: TextStyle(
                                        fontSize: 11,
                                        decoration: TextDecoration.lineThrough,
                                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                      ),
                                    ),
                                    Text(
                                      ' / ${isAm ? product.unitAm : product.unitEn}',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ] else ...[
                                Text(
                                  '${product.priceEtb.toStringAsFixed(product.priceEtb.truncateToDouble() == product.priceEtb ? 0 : 2)} ETB',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                    color: AppColors.redPrimary,
                                  ),
                                ),
                                Text(
                                  '/ ${isAm ? product.unitAm : product.unitEn}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.edit_note, size: 20),
                            tooltip: 'Quick Edit Price',
                            onPressed: () => _showQuickPriceEditDialog(product, appState, isAm),
                          ),
                        ],
                      ),
                    ),

                    // Discount (%) column
                    DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (product.hasDiscount)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.redPrimary.withAlpha(25),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppColors.redPrimary.withAlpha(90)),
                              ),
                              child: Text(
                                '-${product.discountPercent.toStringAsFixed(product.discountPercent.truncateToDouble() == product.discountPercent ? 0 : 1)}%',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.redPrimary,
                                ),
                              ),
                            )
                          else
                            Text(
                              isAm ? 'ቅናሽ የለም (0%)' : 'None (0%)',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                              ),
                            ),
                          const SizedBox(width: 4),
                          IconButton(
                            icon: const Icon(Icons.percent, size: 16, color: AppColors.redPrimary),
                            tooltip: isAm ? 'ቅናሽ አስተካክል' : 'Set Discount %',
                            onPressed: () => _showDiscountDialog(product, appState, isAm),
                          ),
                        ],
                      ),
                    ),

                    // Stock status toggle
                    DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Switch(
                            value: product.inStock,
                            activeThumbColor: AppColors.success,
                            onChanged: (_) {
                              appState.toggleProductStock(product.id);
                            },
                          ),
                          Text(
                            product.inStock ? 'IN STOCK' : 'OUT',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: product.inStock ? AppColors.success : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Featured toggle
                    DataCell(
                      Icon(
                        product.isFeatured ? Icons.star : Icons.star_border,
                        color: product.isFeatured ? AppColors.starGold : Colors.grey,
                        size: 20,
                      ),
                    ),

                    // Actions: Full Edit & Delete
                    DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, size: 18),
                            tooltip: 'Edit Product Details',
                            onPressed: () => _showEditProductDialog(product, appState, isAm),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                            tooltip: 'Remove Product',
                            onPressed: () => _confirmDeleteProduct(product, appState, isAm),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================================
  // MOBILE PRODUCT CARDS
  // =========================================================================
  Widget _buildMobileProductCards(
    List<Product> products,
    AppState appState,
    bool isDark,
    bool isAm,
  ) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image thumbnail
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(
                            Icons.construction,
                            size: 22,
                            color: AppColors.redPrimary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.nameEn,
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                          ),
                          Text(
                            product.nameAm,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: _getCategoryColor(product.categoryId).withAlpha(25),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  isAm ? product.categoryNameAm : product.categoryNameEn,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: _getCategoryColor(product.categoryId),
                                  ),
                                ),
                              ),
                              if (product.hasDiscount)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.redPrimary.withAlpha(25),
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: AppColors.redPrimary.withAlpha(80)),
                                  ),
                                  child: Text(
                                    '-${product.discountPercent.toStringAsFixed(product.discountPercent.truncateToDouble() == product.discountPercent ? 0 : 1)}%',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.redPrimary,
                                    ),
                                  ),
                                ),
                              if (product.isFeatured)
                                const Icon(Icons.star, size: 14, color: AppColors.starGold),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Price
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (product.hasDiscount) ...[
                              Text(
                                '${product.discountedPriceEtb.toStringAsFixed(product.discountedPriceEtb.truncateToDouble() == product.discountedPriceEtb ? 0 : 2)} ETB',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.redPrimary,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    '${product.priceEtb.toStringAsFixed(product.priceEtb.truncateToDouble() == product.priceEtb ? 0 : 2)} ETB',
                                    style: TextStyle(
                                      fontSize: 11,
                                      decoration: TextDecoration.lineThrough,
                                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                    ),
                                  ),
                                  Text(
                                    ' / ${isAm ? product.unitAm : product.unitEn}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ] else ...[
                              Text(
                                '${product.priceEtb.toStringAsFixed(product.priceEtb.truncateToDouble() == product.priceEtb ? 0 : 2)} ETB',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.redPrimary,
                                ),
                              ),
                              Text(
                                ' / ${isAm ? product.unitAm : product.unitEn}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                ),
                              ),
                            ],
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit_note, size: 18),
                          tooltip: 'Quick Edit Price',
                          onPressed: () => _showQuickPriceEditDialog(product, appState, isAm),
                        ),
                        IconButton(
                          icon: const Icon(Icons.percent, size: 16, color: AppColors.redPrimary),
                          tooltip: isAm ? 'ቅናሽ ጨምር' : 'Set Discount %',
                          onPressed: () => _showDiscountDialog(product, appState, isAm),
                        ),
                      ],
                    ),

                    // Stock toggle
                    Row(
                      children: [
                        Text(
                          product.inStock ? 'In Stock' : 'Out',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: product.inStock ? AppColors.success : Colors.grey,
                          ),
                        ),
                        Switch(
                          value: product.inStock,
                          activeThumbColor: AppColors.success,
                          onChanged: (_) {
                            appState.toggleProductStock(product.id);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () => _showDiscountDialog(product, appState, isAm),
                      icon: const Icon(Icons.percent, size: 14, color: AppColors.redPrimary),
                      label: Text(
                        product.hasDiscount
                            ? '-${product.discountPercent.toInt()}%'
                            : (isAm ? 'ቅናሽ' : 'Discount'),
                        style: const TextStyle(color: AppColors.redPrimary),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: () => _showEditProductDialog(product, appState, isAm),
                      icon: const Icon(Icons.edit, size: 14),
                      label: Text(isAm ? 'አስተካክል' : 'Edit'),
                    ),
                    const SizedBox(width: 8),
                    TextButton.icon(
                      style: TextButton.styleFrom(foregroundColor: Colors.red),
                      onPressed: () => _confirmDeleteProduct(product, appState, isAm),
                      icon: const Icon(Icons.delete_outline, size: 14),
                      label: Text(isAm ? 'ሰርዝ' : 'Delete'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // =========================================================================
  // EMPTY STATE
  // =========================================================================
  Widget _buildEmptyState(bool isDark, bool isAm) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        children: [
          const Icon(Icons.search_off, size: 48, color: Colors.grey),
          const SizedBox(height: 12),
          Text(
            isAm ? 'ምንም ምርት አልተገኘም' : 'No products match your criteria',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            isAm
                ? 'እባክዎ ፍለጋዎን ወይም የተመረጡትን ማጣሪያዎች ያስተካክሉ።'
                : 'Try adjusting your search query, category selection, or stock filter.',
            style: TextStyle(
              fontSize: 13,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  void _showDiscountDialog(Product product, AppState appState, bool isAm) {
    final discountController = TextEditingController(
      text: product.discountPercent > 0
          ? product.discountPercent.toStringAsFixed(product.discountPercent.truncateToDouble() == product.discountPercent ? 0 : 1)
          : '',
    );

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          final inputPercent = double.tryParse(discountController.text.trim()) ?? 0.0;
          final validPercent = inputPercent.clamp(0.0, 99.0);
          final discountAmount = product.priceEtb * (validPercent / 100.0);
          final newPrice = (product.priceEtb - discountAmount).clamp(0.0, double.infinity);

          return AlertDialog(
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.redPrimary.withAlpha(25),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(Icons.percent, color: AppColors.redPrimary, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isAm ? 'የቅናሽ መቶኛ አስተካክል' : 'Set Product Discount',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: 440,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.nameEn,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                  Text(
                    product.nameAm,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Original Price Display
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isAm ? 'መደበኛ (የመጀመሪያ) ዋጋ:' : 'Original Price:',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${product.priceEtb.toStringAsFixed(product.priceEtb.truncateToDouble() == product.priceEtb ? 0 : 2)} ETB / ${isAm ? product.unitAm : product.unitEn}',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Discount Input Field
                  TextField(
                    controller: discountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    autofocus: true,
                    decoration: InputDecoration(
                      labelText: isAm ? 'የቅናሽ መቶኛ (%)' : 'Discount Percentage (%)',
                      hintText: 'e.g. 10, 15, 20',
                      suffixText: '%',
                      prefixIcon: const Icon(Icons.local_offer_outlined, size: 20),
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  const SizedBox(height: 10),

                  // Quick Discount Preset Chips
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ActionChip(
                        label: Text(isAm ? 'ቅናሽ አንሳ (0%)' : '0% (Clear)', style: const TextStyle(fontSize: 11)),
                        backgroundColor: validPercent == 0 ? AppColors.redPrimary.withAlpha(40) : null,
                        onPressed: () {
                          setDialogState(() {
                            discountController.text = '0';
                          });
                        },
                      ),
                      ...[5, 10, 15, 20, 25, 30, 50].map((pct) {
                        return ActionChip(
                          label: Text('$pct%', style: const TextStyle(fontSize: 11)),
                          backgroundColor: validPercent == pct ? AppColors.redPrimary.withAlpha(40) : null,
                          onPressed: () {
                            setDialogState(() {
                              discountController.text = '$pct';
                            });
                          },
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Live Calculated Result Card
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: validPercent > 0
                          ? AppColors.success.withAlpha(20)
                          : (isDark ? AppColors.darkCard : AppColors.lightBackground),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: validPercent > 0
                            ? AppColors.success.withAlpha(80)
                            : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              isAm ? 'ቅናሽ መጠን:' : 'Discount Savings:',
                              style: const TextStyle(fontSize: 12),
                            ),
                            Text(
                              '-${discountAmount.toStringAsFixed(discountAmount.truncateToDouble() == discountAmount ? 0 : 2)} ETB (${validPercent.toStringAsFixed(validPercent.truncateToDouble() == validPercent ? 0 : 1)}%)',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: validPercent > 0 ? AppColors.redPrimary : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              isAm ? 'አዲሱ የሽያጭ ዋጋ:' : 'New Customer Price:',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                            ),
                            Text(
                              '${newPrice.toStringAsFixed(newPrice.truncateToDouble() == newPrice ? 0 : 2)} ETB',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                                color: validPercent > 0 ? AppColors.success : AppColors.redPrimary,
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
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(isAm ? 'ተው' : 'Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.redPrimary),
                onPressed: () {
                  final discount = double.tryParse(discountController.text.trim()) ?? 0.0;
                  if (discount >= 0 && discount < 100) {
                    appState.updateProductDiscount(product.id, discount);
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          discount > 0
                              ? 'Applied ${discount.toStringAsFixed(discount.truncateToDouble() == discount ? 0 : 1)}% discount to "${product.nameEn}". New price: ${newPrice.toStringAsFixed(2)} ETB'
                              : 'Discount removed for "${product.nameEn}".',
                        ),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  }
                },
                child: Text(
                  isAm ? 'ቅናሽ አስቀምጥ' : 'Apply Discount',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showQuickPriceEditDialog(Product product, AppState appState, bool isAm) {
    final priceController = TextEditingController(
      text: product.priceEtb.toStringAsFixed(product.priceEtb.truncateToDouble() == product.priceEtb ? 0 : 2),
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isAm ? 'ዋጋ አዘምን' : 'Quick Update Price'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.nameEn,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            Text(
              'Current: ${product.priceEtb} ETB / ${product.unitEn}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              autofocus: true,
              decoration: InputDecoration(
                labelText: isAm ? 'አዲስ ዋጋ (ETB)' : 'New Price (ETB)',
                suffixText: 'ETB',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                _priceAdjustChip(priceController, -10),
                _priceAdjustChip(priceController, -5),
                _priceAdjustChip(priceController, 5),
                _priceAdjustChip(priceController, 10),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(isAm ? 'ተው' : 'Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.redPrimary),
            onPressed: () {
              final newPrice = double.tryParse(priceController.text.trim());
              if (newPrice != null && newPrice > 0) {
                appState.updateProductPrice(product.id, newPrice);
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Price updated to ${newPrice.toStringAsFixed(2)} ETB'),
                    backgroundColor: AppColors.success,
                  ),
                );
              }
            },
            child: Text(isAm ? 'አስቀምጥ' : 'Save Price', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _priceAdjustChip(TextEditingController controller, double percent) {
    return ActionChip(
      label: Text('${percent > 0 ? "+" : ""}${percent.toInt()}%', style: const TextStyle(fontSize: 11)),
      onPressed: () {
        final current = double.tryParse(controller.text.trim()) ?? 0;
        if (current > 0) {
          final adjusted = current * (1 + (percent / 100));
          controller.text = adjusted.toStringAsFixed(adjusted.truncateToDouble() == adjusted ? 0 : 2);
        }
      },
    );
  }

  Widget _imagePresetChip(String label, String path, TextEditingController controller, StateSetter setDialogState) {
    return ActionChip(
      label: Text(label, style: const TextStyle(fontSize: 11)),
      onPressed: () {
        setDialogState(() {
          controller.text = path;
        });
      },
    );
  }

  void _showAddProductDialog(AppState appState, bool isAm) {
    _showProductFormDialog(
      appState: appState,
      isAm: isAm,
      isEdit: false,
      initialProduct: null,
    );
  }

  void _showEditProductDialog(Product product, AppState appState, bool isAm) {
    _showProductFormDialog(
      appState: appState,
      isAm: isAm,
      isEdit: true,
      initialProduct: product,
    );
  }

  void _showProductFormDialog({
    required AppState appState,
    required bool isAm,
    required bool isEdit,
    required Product? initialProduct,
  }) {
    final formKey = GlobalKey<FormState>();

    final nameEnController = TextEditingController(text: initialProduct?.nameEn ?? '');
    final nameAmController = TextEditingController(text: initialProduct?.nameAm ?? '');
    final priceController = TextEditingController(
      text: initialProduct != null
          ? initialProduct.priceEtb.toStringAsFixed(initialProduct.priceEtb.truncateToDouble() == initialProduct.priceEtb ? 0 : 2)
          : '',
    );
    final unitEnController = TextEditingController(text: initialProduct?.unitEn ?? 'pcs');
    final unitAmController = TextEditingController(text: initialProduct?.unitAm ?? 'ፍሬ');
    final discountController = TextEditingController(
      text: initialProduct != null && initialProduct.discountPercent > 0
          ? initialProduct.discountPercent.toStringAsFixed(initialProduct.discountPercent.truncateToDouble() == initialProduct.discountPercent ? 0 : 1)
          : '',
    );
    final descEnController = TextEditingController(text: initialProduct?.descriptionEn ?? '');
    final descAmController = TextEditingController(text: initialProduct?.descriptionAm ?? '');
    final imageUrlController = TextEditingController(
      text: initialProduct?.imageUrl ?? AppAssets.productEga,
    );

    String categoryId = initialProduct?.categoryId ?? 'roofing';
    bool inStock = initialProduct?.inStock ?? true;
    bool isFeatured = initialProduct?.isFeatured ?? false;
    bool isPopular = initialProduct?.isPopular ?? false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(
              isEdit
                  ? (isAm ? 'ምርት አስተካክል' : 'Edit Product')
                  : (isAm ? 'አዲስ ምርት ጨምር' : 'Add New Product'),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            content: SizedBox(
              width: 550,
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name EN
                      TextFormField(
                        controller: nameEnController,
                        decoration: const InputDecoration(
                          labelText: 'Product Name (English) *',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),

                      // Name AM
                      TextFormField(
                        controller: nameAmController,
                        decoration: const InputDecoration(
                          labelText: 'Product Name (Amharic) *',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),

                      // Category dropdown
                      DropdownButtonFormField<String>(
                        initialValue: categoryId,
                        decoration: const InputDecoration(
                          labelText: 'Category *',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'roofing', child: Text('Roofing Sheets (EGA & CIS) & Tiles')),
                          DropdownMenuItem(value: 'structural-steel', child: Text('Structural Steel (ቱቦላሬ / Hollow)')),
                          DropdownMenuItem(value: 'rebar', child: Text('Reinforcement Steel / Rebar (ፌሮ)')),
                          DropdownMenuItem(value: 'cement', child: Text('Cement (ሲሚንቶ)')),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setDialogState(() {
                              categoryId = val;
                              // Auto set appropriate image if default
                              if (!isEdit) {
                                switch (val) {
                                  case 'roofing':
                                    imageUrlController.text = AppAssets.productEga;
                                    break;
                                  case 'structural-steel':
                                    imageUrlController.text = AppAssets.productSteelShs;
                                    break;
                                  case 'rebar':
                                    imageUrlController.text = AppAssets.productRebar;
                                    break;
                                  case 'cement':
                                    imageUrlController.text = AppAssets.productCementDangote;
                                    break;
                                }
                              }
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),

                      // Price & Units
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: TextFormField(
                              controller: priceController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(
                                labelText: 'Price (ETB) *',
                                suffixText: 'ETB',
                                border: OutlineInputBorder(),
                              ),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) return 'Required';
                                final num = double.tryParse(v.trim());
                                if (num == null || num <= 0) return 'Invalid price';
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller: unitEnController,
                              decoration: const InputDecoration(
                                labelText: 'Unit (EN)',
                                hintText: 'pcs, m, bundle',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller: unitAmController,
                              decoration: const InputDecoration(
                                labelText: 'Unit (AM)',
                                hintText: 'ፍሬ፣ ሜትር',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Discount Percentage
                      TextFormField(
                        controller: discountController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          labelText: isAm ? 'ቅናሽ በመቶኛ (%)' : 'Discount Percentage (%)',
                          hintText: '0 - 90',
                          suffixText: '%',
                          helperText: isAm
                              ? 'አማራጭ፡ ለደንበኞች የሚደረግ ቅናሽ (ምሳሌ፡ 15 ለ 15% ቅናሽ)'
                              : 'Optional promotional discount (e.g. 15 for 15% OFF)',
                          border: const OutlineInputBorder(),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return null;
                          final num = double.tryParse(v.trim());
                          if (num == null || num < 0 || num >= 100) {
                            return isAm ? 'ከ 0 እስከ 99 ያስገቡ' : 'Enter a percentage between 0 and 99';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                       // Image URL / Asset & Local Upload
                       Row(
                         children: [
                           Expanded(
                             child: TextFormField(
                               controller: imageUrlController,
                               onChanged: (_) => setDialogState(() {}),
                               decoration: const InputDecoration(
                                 labelText: 'Image Asset, URL or Base64 *',
                                 border: OutlineInputBorder(),
                                 helperText: 'Paste URL, pick preset, or upload local image file',
                               ),
                             ),
                           ),
                           const SizedBox(width: 8),
                           ElevatedButton.icon(
                             onPressed: () async {
                               try {
                                 final result = await FilePicker.platform.pickFiles(
                                   type: FileType.image,
                                   allowMultiple: false,
                                   withData: true,
                                 );
                                 if (!context.mounted) return;
                                 if (result != null && result.files.single.bytes != null) {
                                   final bytes = result.files.single.bytes!;
                                   final ext = result.files.single.extension ?? 'png';
                                   final base64Str = base64Encode(bytes);
                                   setDialogState(() {
                                     imageUrlController.text = 'data:image/$ext;base64,$base64Str';
                                   });
                                   ScaffoldMessenger.of(context).showSnackBar(
                                     const SnackBar(
                                       content: Text('Local image uploaded successfully!'),
                                       backgroundColor: AppColors.success,
                                     ),
                                   );
                                 }
                               } catch (e) {
                                 ScaffoldMessenger.of(context).showSnackBar(
                                   SnackBar(
                                     content: Text('Failed to pick image: $e'),
                                     backgroundColor: AppColors.redPrimary,
                                   ),
                                 );
                               }
                             },
                             icon: const Icon(Icons.upload_file, size: 16),
                             label: Text(isAm ? 'ምስል ጫን' : 'Upload'),
                             style: ElevatedButton.styleFrom(
                               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                             ),
                           ),
                         ],
                       ),
                       const SizedBox(height: 8),
                       if (imageUrlController.text.trim().isNotEmpty) ...[
                         Row(
                           children: [
                             Container(
                               height: 60,
                               width: 60,
                               decoration: BoxDecoration(
                                 border: Border.all(color: Colors.grey),
                               ),
                               child: AppProductImage(
                                 imagePath: imageUrlController.text.trim(),
                                 fit: BoxFit.cover,
                               ),
                             ),
                             const SizedBox(width: 12),
                             const Text(
                               'Image Preview Active',
                               style: TextStyle(fontSize: 12, color: Colors.grey, fontStyle: FontStyle.italic),
                             ),
                           ],
                         ),
                         const SizedBox(height: 8),
                       ],
                       Wrap(
                         spacing: 6,
                         runSpacing: 6,
                         children: [
                           _imagePresetChip('Dangote', AppAssets.productCementDangote, imageUrlController, setDialogState),
                           _imagePresetChip('Habesha', AppAssets.productCementHabesha, imageUrlController, setDialogState),
                           _imagePresetChip('Rebar', AppAssets.productRebar, imageUrlController, setDialogState),
                           _imagePresetChip('SHS Steel', AppAssets.productSteelShs, imageUrlController, setDialogState),
                           _imagePresetChip('EGA Roof', AppAssets.productEga, imageUrlController, setDialogState),
                           _imagePresetChip('CIS Sheet', AppAssets.productCisGalvanized, imageUrlController, setDialogState),
                         ],
                       ),
                       const SizedBox(height: 12),

                      // Description EN
                      TextFormField(
                        controller: descEnController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Description (English)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Description AM
                      TextFormField(
                        controller: descAmController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Description (Amharic)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Toggles
                      SwitchListTile(
                        title: const Text('In Stock'),
                        subtitle: const Text('Customers can order and request quote'),
                        value: inStock,
                        activeThumbColor: AppColors.success,
                        onChanged: (val) => setDialogState(() => inStock = val),
                      ),
                      SwitchListTile(
                        title: const Text('Featured on Homepage'),
                        value: isFeatured,
                        activeThumbColor: AppColors.starGold,
                        onChanged: (val) => setDialogState(() => isFeatured = val),
                      ),
                      SwitchListTile(
                        title: const Text('Mark as Popular'),
                        value: isPopular,
                        activeThumbColor: AppColors.redPrimary,
                        onChanged: (val) => setDialogState(() => isPopular = val),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(isAm ? 'ተው' : 'Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.redPrimary),
                onPressed: () {
                  if (formKey.currentState?.validate() ?? false) {
                    final price = double.parse(priceController.text.trim());
                    final discount = double.tryParse(discountController.text.trim()) ?? 0.0;
                    final catNames = _getCategoryNames(categoryId);

                    if (isEdit && initialProduct != null) {
                      final updated = initialProduct.copyWith(
                        nameEn: nameEnController.text.trim(),
                        nameAm: nameAmController.text.trim(),
                        categoryId: categoryId,
                        categoryNameEn: catNames.$1,
                        categoryNameAm: catNames.$2,
                        priceEtb: price,
                        discountPercent: discount,
                        unitEn: unitEnController.text.trim().isEmpty ? 'pcs' : unitEnController.text.trim(),
                        unitAm: unitAmController.text.trim().isEmpty ? 'ፍሬ' : unitAmController.text.trim(),
                        imageUrl: imageUrlController.text.trim().isEmpty
                            ? initialProduct.imageUrl
                            : imageUrlController.text.trim(),
                        descriptionEn: descEnController.text.trim(),
                        descriptionAm: descAmController.text.trim(),
                        inStock: inStock,
                        isFeatured: isFeatured,
                        isPopular: isPopular,
                      );
                      appState.updateProduct(updated);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Product updated successfully'),
                          backgroundColor: AppColors.success,
                        ),
                      );
                    } else {
                      final newId = 'p-$categoryId-${DateTime.now().millisecondsSinceEpoch}';
                      final resolvedImage = imageUrlController.text.trim().isEmpty
                          ? AppAssets.productEga
                          : imageUrlController.text.trim();
                      final newProduct = Product(
                        id: newId,
                        nameEn: nameEnController.text.trim(),
                        nameAm: nameAmController.text.trim(),
                        categoryId: categoryId,
                        categoryNameEn: catNames.$1,
                        categoryNameAm: catNames.$2,
                        priceEtb: price,
                        discountPercent: discount,
                        unitEn: unitEnController.text.trim().isEmpty ? 'pcs' : unitEnController.text.trim(),
                        unitAm: unitAmController.text.trim().isEmpty ? 'ፍሬ' : unitAmController.text.trim(),
                        imageUrl: resolvedImage,
                        gallery: [resolvedImage],
                        descriptionEn: descEnController.text.trim(),
                        descriptionAm: descAmController.text.trim(),
                        specs: const {},
                        inStock: inStock,
                        isFeatured: isFeatured,
                        isPopular: isPopular,
                        rating: 4.8,
                        reviewCount: 5,
                      );
                      appState.addProduct(newProduct);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('New product added to catalog'),
                          backgroundColor: AppColors.success,
                        ),
                      );
                    }
                    Navigator.of(ctx).pop();
                  }
                },
                child: Text(
                  isAm ? 'አስቀምጥ' : 'Save Product',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _confirmDeleteProduct(Product product, AppState appState, bool isAm) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isAm ? 'ምርት ሰርዝ?' : 'Delete Product?'),
        content: Text(
          isAm
              ? '"${product.nameAm}"ን ከካታሎግ መሰረዝ ይፈልጋሉ?'
              : 'Are you sure you want to permanently delete "${product.nameEn}" from the catalog? This can be undone by resetting to defaults.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(isAm ? 'ተው' : 'Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              appState.deleteProduct(product.id);
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Product "${product.nameEn}" removed.'),
                  backgroundColor: AppColors.warning,
                ),
              );
            },
            child: Text(isAm ? 'ሰርዝ' : 'Delete', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmResetDefaults(AppState appState, bool isAm) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isAm ? 'ወደ መጀመሪያው መልስ?' : 'Reset to Default Catalog?'),
        content: Text(
          isAm
              ? 'ይህ እርምጃ ሁሉንም የተጨመሩ ወይም የተቀየሩ ምርቶችን አጥፍቶ ወደ ፋብሪካው መደበኛ ካታሎግ ይመልሳል። መቀጠል ይፈልጋሉ?'
              : 'This will revert all product prices and listings back to the factory defaults. Custom added items will be removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(isAm ? 'ተው' : 'Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(isAm ? 'አዎ፣ መልስ' : 'Reset Everything', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      appState.resetProductsToDefault();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Catalog restored to default listings and prices.'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    }
  }

  Color _getCategoryColor(String categoryId) {
    switch (categoryId) {
      case 'roofing':
        return AppColors.redPrimary;
      case 'structural-steel':
        return AppColors.info;
      case 'rebar':
        return const Color(0xFF8B5CF6);
      case 'cement':
        return const Color(0xFF10B981);
      default:
        return AppColors.warning;
    }
  }

  (String, String) _getCategoryNames(String categoryId) {
    switch (categoryId) {
      case 'roofing':
        return ('Roofing Sheets (EGA & CIS) & Tiles', 'የጣሪያ ቆርቆሮ (ኢጂኤና CIS) እና ታይልስ');
      case 'structural-steel':
        return ('Structural Steel (ቱቦላሬ / Hollow Sections)', 'የመዋቅር ብረት (ቱቦላሬ)');
      case 'rebar':
        return ('Reinforcement Steel / Rebar (ፌሮ)', 'የአርማታ ብረት (ፌሮ)');
      case 'cement':
        return ('Cement (ሲሚንቶ)', 'ሲሚንቶ');
      default:
        return ('General Materials', 'አጠቃላይ ማቴሪያሎች');
    }
  }
}
