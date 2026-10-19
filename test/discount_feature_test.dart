import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ethio_premium_trading/models/cart_item.dart';
import 'package:ethio_premium_trading/models/product.dart';
import 'package:ethio_premium_trading/providers/app_state.dart';
import 'package:ethio_premium_trading/screens/manage_screen.dart';
import 'package:ethio_premium_trading/services/product_repository.dart';
import 'package:ethio_premium_trading/widgets/product_card.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({'ept_manager_session_v1': true});
    ProductRepository.resetToDefaultProducts();
  });

  group('Product Discount Model Unit Tests', () {
    test('Default product has 0% discount and regular price', () {
      const product = Product(
        id: 'test-1',
        nameEn: 'EGA 28',
        nameAm: 'ኢጂኤ 28',
        categoryId: 'roofing',
        categoryNameEn: 'Roofing Sheet',
        categoryNameAm: 'የጣሪያ ቆርቆሮ',
        priceEtb: 1000.0,
        unitEn: 'm',
        unitAm: 'ሜ',
        rating: 4.8,
        reviewCount: 10,
        imageUrl: '',
        gallery: [],
        descriptionEn: '',
        descriptionAm: '',
        specs: {},
      );

      expect(product.discountPercent, equals(0.0));
      expect(product.hasDiscount, isFalse);
      expect(product.discountedPriceEtb, equals(1000.0));
    });

    test('Product with discount calculates discountedPriceEtb correctly', () {
      const product = Product(
        id: 'test-2',
        nameEn: 'Rebar #16',
        nameAm: 'ፌሮ #16',
        categoryId: 'rebar',
        categoryNameEn: 'Rebar',
        categoryNameAm: 'ፌሮ',
        priceEtb: 2000.0,
        unitEn: 'pcs',
        unitAm: 'ፍሬ',
        rating: 4.9,
        reviewCount: 20,
        imageUrl: '',
        gallery: [],
        descriptionEn: '',
        descriptionAm: '',
        specs: {},
        discountPercent: 25.0, // 25% discount
      );

      expect(product.discountPercent, equals(25.0));
      expect(product.hasDiscount, isTrue);
      expect(product.discountedPriceEtb, equals(1500.0)); // 2000 * 0.75 = 1500
    });

    test('Product serialization preserves discountPercent', () {
      const product = Product(
        id: 'test-3',
        nameEn: 'Cement Dangote',
        nameAm: 'ዳንጎቴ ሲሚንቶ',
        categoryId: 'cement',
        categoryNameEn: 'Cement',
        categoryNameAm: 'ሲሚንቶ',
        priceEtb: 1500.0,
        unitEn: 'bag',
        unitAm: 'ጆንያ',
        rating: 5.0,
        reviewCount: 15,
        imageUrl: '',
        gallery: [],
        descriptionEn: '',
        descriptionAm: '',
        specs: {},
        discountPercent: 10.0,
      );

      final json = product.toJson();
      expect(json['discountPercent'], equals(10.0));

      final deserialized = Product.fromJson(json);
      expect(deserialized.discountPercent, equals(10.0));
      expect(deserialized.hasDiscount, isTrue);
      expect(deserialized.discountedPriceEtb, equals(1350.0));
    });

    test('CartItem unitPrice and totalPrice respect product discount', () {
      const product = Product(
        id: 'test-4',
        nameEn: 'Tubolare Steel 80x80',
        nameAm: 'ቱቦላሬ 80x80',
        categoryId: 'structural-steel',
        categoryNameEn: 'Structural Steel',
        categoryNameAm: 'የመዋቅር ብረት',
        priceEtb: 4000.0,
        unitEn: 'pcs',
        unitAm: 'ፍሬ',
        rating: 4.8,
        reviewCount: 5,
        imageUrl: '',
        gallery: [],
        descriptionEn: '',
        descriptionAm: '',
        specs: {},
        discountPercent: 20.0, // 20% off -> 3200 ETB
      );

      final item = CartItem(product: product, quantity: 3);
      expect(item.unitPrice, equals(3200.0));
      expect(item.totalPrice, equals(9600.0));
    });
  });

  group('AppState Discount Operations', () {
    test('AppState updates product discount and notifies listeners', () {
      final appState = AppState();
      final targetProduct = appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28');
      expect(targetProduct.discountPercent, equals(0.0));

      appState.updateProductDiscount('p-roof-ega-28', 15.0);

      final updated = appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28');
      expect(updated.discountPercent, equals(15.0));
      expect(updated.hasDiscount, isTrue);
      expect(updated.discountedPriceEtb, equals(targetProduct.priceEtb * 0.85));

      // Display price checks
      expect(appState.getProductDisplayPrice(updated), equals(targetProduct.priceEtb * 0.85));
      expect(appState.getProductOriginalDisplayPrice(updated), equals(targetProduct.priceEtb));
    });

    test('AppState price sorting respects discounted price', () {
      final appState = AppState();
      // Set a steep discount on a normally expensive item
      final expensiveItem = appState.allProducts.firstWhere((p) => p.id == 'p-precis-28'); // 2200 ETB
      appState.updateProductDiscount(expensiveItem.id, 90.0); // Now 220 ETB

      appState.setSortBy('price_asc');
      final filtered = appState.getFilteredProducts();
      expect(filtered.first.id, equals(expensiveItem.id));
    });
  });

  group('ProductCard Discount Badge & Old/New Price UI Tests', () {
    testWidgets('ProductCard displays discount badge and old/new prices when discounted', (tester) async {
      const discountedProduct = Product(
        id: 'p-discount-test',
        nameEn: 'Discounted Sheet',
        nameAm: 'የተቀነሰ ቆርቆሮ',
        categoryId: 'roofing',
        categoryNameEn: 'Roofing Sheet',
        categoryNameAm: 'የጣሪያ ቆርቆሮ',
        priceEtb: 1000.0,
        unitEn: 'pcs',
        unitAm: 'ፍሬ',
        rating: 4.8,
        reviewCount: 12,
        imageUrl: '',
        gallery: [],
        descriptionEn: '',
        descriptionAm: '',
        specs: {},
        discountPercent: 20.0, // 20% discount: new price 800, old price 1000
      );

      final appState = AppState();

      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: appState,
          child: const MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 300,
                child: ProductCard(product: discountedProduct, isCompact: false),
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Check discount badge is visible
      expect(find.text('-20% OFF'), findsOneWidget);

      // Check new price (800 ETB) and old price (1,000 ETB) are visible
      expect(find.text('800 ETB'), findsOneWidget);
      expect(find.text('1,000 ETB'), findsOneWidget);
    });

    testWidgets('ProductCard does not display discount badge when discount is 0%', (tester) async {
      const regularProduct = Product(
        id: 'p-regular-test',
        nameEn: 'Standard Sheet',
        nameAm: 'መደበኛ ቆርቆሮ',
        categoryId: 'roofing',
        categoryNameEn: 'Roofing Sheet',
        categoryNameAm: 'የጣሪያ ቆርቆሮ',
        priceEtb: 1000.0,
        unitEn: 'pcs',
        unitAm: 'ፍሬ',
        rating: 4.8,
        reviewCount: 12,
        imageUrl: '',
        gallery: [],
        descriptionEn: '',
        descriptionAm: '',
        specs: {},
        discountPercent: 0.0,
      );

      final appState = AppState();

      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: appState,
          child: const MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 300,
                child: ProductCard(product: regularProduct, isCompact: false),
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.textContaining('% OFF'), findsNothing);
      expect(find.text('1,000 ETB'), findsOneWidget);
    });
  });

  group('Manage Screen Discount Management UI Tests', () {
    testWidgets('Manage Screen shows Discount column and opens Discount Dialog', (tester) async {
      tester.view.physicalSize = const Size(1800, 1000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState();

      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: appState,
          child: const MaterialApp(
            home: ManageScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Check Discount column header is present
      expect(find.text('Discount (%)'), findsOneWidget);

      // Find quick discount percent icon button
      final discountButtons = find.byIcon(Icons.percent);
      expect(discountButtons, findsWidgets);

      // Ensure visible and tap first discount button to open dialog
      await tester.ensureVisible(discountButtons.first);
      await tester.pumpAndSettle();
      await tester.tap(discountButtons.first);
      await tester.pumpAndSettle();

      // Verify Set Product Discount dialog opened
      expect(find.text('Set Product Discount'), findsOneWidget);
      expect(find.text('Discount Percentage (%)'), findsOneWidget);
      expect(find.text('10%'), findsWidgets);
      expect(find.text('Apply Discount'), findsOneWidget);

      // Tap 10% preset chip
      await tester.tap(find.widgetWithText(ActionChip, '10%'));
      await tester.pumpAndSettle();

      // Tap Apply Discount
      await tester.tap(find.text('Apply Discount'));
      await tester.pumpAndSettle();

      // Verify product was updated in appState
      final updatedProduct = appState.allProducts.first;
      expect(updatedProduct.discountPercent, equals(10.0));
      expect(updatedProduct.hasDiscount, isTrue);
    });
  });
}
