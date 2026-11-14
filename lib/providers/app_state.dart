import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_strings.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/product_repository.dart';

class AppState extends ChangeNotifier {
  String _currentLanguage = 'en';
  ThemeMode _themeMode = ThemeMode.dark;
  final List<CartItem> _cartItems = [];

  // Mobile App Mode (Spotify/standard native app layout vs website)
  // Native Android and iOS builds ALWAYS run in mobile app mode (with the native bottom nav bar).
  // On Web, it defaults to website mode (false) but can be previewed or toggled.
  bool _isMobileAppMode;
  int _selectedMobileTab = 0; // 0: Home, 1: Products, 2: Quote, 3: Cart, 4: More

  // Filter & Search states
  String _searchQuery = '';
  String? _selectedCategoryId;
  double _minPrice = 0;
  double _maxPrice = 500000;
  String _sortBy = 'featured';

  AppState({bool? initialMobileAppMode})
      : _isMobileAppMode = initialMobileAppMode ?? !kIsWeb {
    _loadPreferences(initialMobileAppMode: initialMobileAppMode);
    _loadManagedProducts();
  }

  Future<void> _loadManagedProducts() async {
    await ProductRepository.loadCustomProducts();
    notifyListeners();
  }

  // Getters
  String get currentLanguage => _currentLanguage;
  bool get isAmharic => _currentLanguage == 'am';
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  bool get isMobileAppMode => _isMobileAppMode;
  int get selectedMobileTab => _selectedMobileTab;

  String get searchQuery => _searchQuery;
  String? get selectedCategoryId => _selectedCategoryId;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;
  String get sortBy => _sortBy;

  bool _pricesWithVat = false;
  bool get pricesWithVat => _pricesWithVat;
  void setPricesWithVat(bool value) {
    if (_pricesWithVat != value) {
      _pricesWithVat = value;
      notifyListeners();
    }
  }
  void togglePricesWithVat() => setPricesWithVat(!_pricesWithVat);
  double getProductDisplayPrice(Product p) =>
      _pricesWithVat ? p.discountedPriceEtb * 1.15 : p.discountedPriceEtb;

  double getProductOriginalDisplayPrice(Product p) =>
      _pricesWithVat ? p.priceEtb * 1.15 : p.priceEtb;

  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get vat => subtotal * 0.15; // Ethiopian 15% VAT

  double get deliveryFee => 0.0;

  double get total => subtotal + vat + deliveryFee;

  String tr(String key, {Map<String, String>? params}) {
    return AppStrings.get(key, _currentLanguage, params: params);
  }

  // Preference persistence
  Future<void> _loadPreferences({bool? initialMobileAppMode}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _currentLanguage = prefs.getString('pref_lang') ?? 'en';
      final isDark = prefs.getBool('pref_dark_mode') ?? true;
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

      if (initialMobileAppMode != null) {
        _isMobileAppMode = initialMobileAppMode;
      } else if (!kIsWeb) {
        // Native mobile builds (Android & iOS): ALWAYS enforce mobile app mode with bottom navigation bar!
        // Never allow stale SharedPreferences or web flags to switch native app into website mode.
        _isMobileAppMode = true;
      } else {
        if (prefs.containsKey('pref_mobile_app_mode')) {
          _isMobileAppMode = prefs.getBool('pref_mobile_app_mode') ?? false;
        } else {
          final uri = Uri.base;
          if (uri.queryParameters['mode'] == 'app' || uri.queryParameters['app'] == '1') {
            _isMobileAppMode = true;
          } else {
            _isMobileAppMode = false;
          }
        }
      }

      notifyListeners();
    } catch (_) {}
  }

  void setMobileTab(int index) {
    if (_selectedMobileTab != index) {
      _selectedMobileTab = index;
      notifyListeners();
    }
  }

  Future<void> setMobileAppMode(bool value) async {
    if (!kIsWeb && !value) return; // Prevent disabling mobile app mode on native mobile apps
    if (_isMobileAppMode != value) {
      _isMobileAppMode = value;
      notifyListeners();
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('pref_mobile_app_mode', value);
      } catch (_) {}
    }
  }

  Future<void> toggleMobileAppMode() async {
    await setMobileAppMode(!_isMobileAppMode);
  }

  Future<void> toggleLanguage() async {
    _currentLanguage = _currentLanguage == 'en' ? 'am' : 'en';
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('pref_lang', _currentLanguage);
    } catch (_) {}
  }

  Future<void> setLanguage(String lang) async {
    if (_currentLanguage == lang) return;
    _currentLanguage = lang;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('pref_lang', _currentLanguage);
    } catch (_) {}
  }

  Future<void> toggleTheme() async {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('pref_dark_mode', _themeMode == ThemeMode.dark);
    } catch (_) {}
  }

  // Cart operations
  void addToCart(Product product, {int quantity = 1, String? selectedColor}) {
    final existingIndex = _cartItems.indexWhere(
      (item) => item.product.id == product.id && item.selectedColor == selectedColor,
    );
    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _cartItems.add(CartItem(product: product, quantity: quantity, selectedColor: selectedColor));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int delta) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      final newQty = _cartItems[index].quantity + delta;
      if (newQty <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index].quantity = newQty;
      }
      notifyListeners();
    }
  }

  void setQuantity(String productId, int newQty) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (newQty <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index].quantity = newQty;
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // Search & Filter Operations
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  void setPriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    notifyListeners();
  }

  void setSortBy(String sort) {
    _sortBy = sort;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategoryId = null;
    _minPrice = 0;
    _maxPrice = 500000;
    _sortBy = 'featured';
    notifyListeners();
  }

  List<Product> getFilteredProducts() {
    return ProductRepository.products.where((p) {
      // Category filter
      if (_selectedCategoryId != null &&
          _selectedCategoryId!.isNotEmpty &&
          p.categoryId != _selectedCategoryId) {
        return false;
      }
      // Price range filter
      final effectivePrice = p.discountedPriceEtb;
      if (effectivePrice < _minPrice || effectivePrice > _maxPrice) {
        return false;
      }
      // Search query filter
      if (_searchQuery.trim().isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final matchEn = p.nameEn.toLowerCase().contains(query);
        final matchAm = p.nameAm.toLowerCase().contains(query);
        final matchCategory = p.categoryNameEn.toLowerCase().contains(query) ||
            p.categoryNameAm.toLowerCase().contains(query);
        final matchDesc = p.descriptionEn.toLowerCase().contains(query) ||
            p.descriptionAm.toLowerCase().contains(query);
        if (!matchEn && !matchAm && !matchCategory && !matchDesc) {
          return false;
        }
      }
      return true;
    }).toList()
      ..sort((a, b) {
        switch (_sortBy) {
          case 'price_asc':
            return a.discountedPriceEtb.compareTo(b.discountedPriceEtb);
          case 'price_desc':
            return b.discountedPriceEtb.compareTo(a.discountedPriceEtb);
          case 'rating':
            return b.rating.compareTo(a.rating);
          case 'featured':
          default:
            if (a.isFeatured && !b.isFeatured) return -1;
            if (!a.isFeatured && b.isFeatured) return 1;
            return b.rating.compareTo(a.rating);
        }
      });
  }

  // Manager Product Operations
  List<Product> get allProducts => List.unmodifiable(ProductRepository.products);

  void addProduct(Product product) {
    ProductRepository.addProduct(product);
    notifyListeners();
  }

  void updateProduct(Product product) {
    ProductRepository.updateProduct(product);
    notifyListeners();
  }

  void updateProductPrice(String productId, double newPrice) {
    final product = ProductRepository.getProductById(productId);
    if (product != null) {
      ProductRepository.updateProduct(product.copyWith(priceEtb: newPrice));
      notifyListeners();
    }
  }

  void updateProductDiscount(String productId, double discountPercent) {
    final product = ProductRepository.getProductById(productId);
    if (product != null) {
      final sanitizedPercent = discountPercent.clamp(0.0, 99.0);
      ProductRepository.updateProduct(product.copyWith(discountPercent: sanitizedPercent));
      notifyListeners();
    }
  }

  void toggleProductStock(String productId) {
    final product = ProductRepository.getProductById(productId);
    if (product != null) {
      ProductRepository.updateProduct(product.copyWith(inStock: !product.inStock));
      notifyListeners();
    }
  }

  void deleteProduct(String productId) {
    ProductRepository.deleteProduct(productId);
    notifyListeners();
  }

  void resetProductsToDefault() {
    ProductRepository.resetToDefaultProducts();
    notifyListeners();
  }
}
