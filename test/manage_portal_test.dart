import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ethio_premium_trading/core/constants/app_assets.dart';
import 'package:ethio_premium_trading/models/product.dart';
import 'package:ethio_premium_trading/providers/app_state.dart';
import 'package:ethio_premium_trading/screens/manage_screen.dart';
import 'package:ethio_premium_trading/services/product_repository.dart';
import 'package:ethio_premium_trading/widgets/app_drawer.dart';
import 'package:ethio_premium_trading/widgets/app_header.dart';
import 'package:ethio_premium_trading/widgets/verify_et_standalone_dialog.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ProductRepository.resetToDefaultProducts();
  });

  group('Manager Product Operations in AppState', () {
    test('AppState initial product count matches default catalog', () {
      final appState = AppState();
      expect(appState.allProducts.length, greaterThanOrEqualTo(40));
    });

    test('AppState updates product price and notifies listeners', () {
      final appState = AppState();
      final initialProduct = appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28');
      final originalPrice = initialProduct.priceEtb;

      appState.updateProductPrice('p-roof-ega-28', 1250.0);

      final updatedProduct = appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28');
      expect(updatedProduct.priceEtb, equals(1250.0));
      expect(updatedProduct.priceEtb, isNot(equals(originalPrice)));
    });

    test('AppState toggles stock status', () {
      final appState = AppState();
      final initialProduct = appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28');
      final originalStock = initialProduct.inStock;

      appState.toggleProductStock('p-roof-ega-28');

      final toggled = appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28');
      expect(toggled.inStock, equals(!originalStock));
    });

    test('AppState adds, updates, and deletes product', () {
      final appState = AppState();
      final initialCount = appState.allProducts.length;

      const newProd = Product(
        id: 'p-test-custom-1',
        nameEn: 'Custom Test Beam',
        nameAm: 'ብጁ የሙከራ ጨረር',
        categoryId: 'structural-steel',
        categoryNameEn: 'Structural Steel',
        categoryNameAm: 'የመዋቅር ብረት',
        priceEtb: 3500.0,
        unitEn: 'pcs',
        unitAm: 'ፍሬ',
        rating: 5.0,
        reviewCount: 1,
        imageUrl: AppAssets.productSteelShs,
        gallery: [AppAssets.productSteelShs],
        descriptionEn: 'Test Description',
        descriptionAm: 'የሙከራ ማብራሪያ',
        specs: {},
        inStock: true,
      );

      // Add
      appState.addProduct(newProd);
      expect(appState.allProducts.length, equals(initialCount + 1));
      expect(appState.allProducts.any((p) => p.id == 'p-test-custom-1'), isTrue);

      // Update
      appState.updateProduct(newProd.copyWith(priceEtb: 3900.0, nameEn: 'Updated Test Beam'));
      final found = appState.allProducts.firstWhere((p) => p.id == 'p-test-custom-1');
      expect(found.priceEtb, equals(3900.0));
      expect(found.nameEn, equals('Updated Test Beam'));

      // Delete
      appState.deleteProduct('p-test-custom-1');
      expect(appState.allProducts.length, equals(initialCount));
      expect(appState.allProducts.any((p) => p.id == 'p-test-custom-1'), isFalse);
    });

    test('Reset defaults restores factory product catalog', () {
      final appState = AppState();
      final originalPrice = appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28').priceEtb;

      appState.updateProductPrice('p-roof-ega-28', 99999.0);
      expect(appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28').priceEtb, equals(99999.0));

      appState.resetProductsToDefault();
      expect(appState.allProducts.firstWhere((p) => p.id == 'p-roof-ega-28').priceEtb, equals(originalPrice));
    });
  });

  group('Verify.ET Relocation Verification', () {
    testWidgets('AppHeader does not contain Verify.ET button', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => AppState(),
          child: const MaterialApp(
            home: Scaffold(
              appBar: AppHeader(activeRoute: '/'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Ensure no Verify.ET tooltip or icon in public header
      expect(find.byTooltip('Verify Bank Receipt (Verify.ET)'), findsNothing);
      expect(find.byTooltip('የባንክ ደረሰኝ በVerify.ET አረጋግጥ'), findsNothing);
    });

    testWidgets('AppDrawer does not contain Verify.ET list item', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => AppState(),
          child: const MaterialApp(
            home: Scaffold(
              drawer: AppDrawer(activeRoute: '/'),
              body: Text('Home'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open drawer
      final scaffoldState = tester.state<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('Verify Bank Receipt (Verify.ET)'), findsNothing);
      expect(find.text('የባንክ ደረሰኝ በVerify.ET አረጋግጥ'), findsNothing);
    });
  });

  group('ManageScreen Secret Portal & Authentication', () {
    testWidgets('Shows authentication login gate initially when not logged in', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => AppState(),
          child: const MaterialApp(
            home: ManageScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('RESTRICTED ACCESS • /MANAGE'), findsOneWidget);
      expect(find.text('Manager Authentication'), findsOneWidget);
      expect(find.text('Access Manager Dashboard'), findsOneWidget);
    });

    testWidgets('Shows error on invalid credentials', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => AppState(),
          child: const MaterialApp(
            home: ManageScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Enter invalid credentials
      final textFields = find.byType(TextField);
      await tester.enterText(textFields.at(0), 'wronguser');
      await tester.enterText(textFields.at(1), 'wrongpass');
      await tester.tap(find.text('Access Manager Dashboard'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Invalid credentials'), findsOneWidget);
    });

    testWidgets('Successfully logs into Manager Dashboard with valid credentials', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => AppState(),
          child: const MaterialApp(
            home: ManageScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Use quick demo credentials button
      await tester.tap(find.textContaining('Quick Demo: user "manager"'));
      await tester.pumpAndSettle();

      // Click Access Manager Dashboard
      await tester.tap(find.text('Access Manager Dashboard'));
      await tester.pumpAndSettle();

      // Verify dashboard is shown
      expect(find.text('Ethio Premium Trading — Manager Portal'), findsOneWidget);
      expect(find.textContaining('Product Inventory'), findsOneWidget);

      // Verify Verify.ET button exists in Manager Portal
      expect(find.textContaining('Verify.ET'), findsWidgets);
      expect(find.text('+ Add New Product'), findsOneWidget);
    });

    testWidgets('Verify.ET button in Manager Portal opens verification dialog', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      SharedPreferences.setMockInitialValues({'ept_manager_session_v1': true});

      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => AppState(),
          child: const MaterialApp(
            home: ManageScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find Open Verification Tool
      final verifyButton = find.text('Open Verification Tool');
      expect(verifyButton, findsOneWidget);
      await tester.tap(verifyButton);
      await tester.pumpAndSettle();

      // Check dialog opened
      expect(find.byType(VerifyEtStandaloneDialog), findsOneWidget);
    });
  });
}
