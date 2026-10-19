import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:ethio_premium_trading/providers/app_state.dart';
import 'package:ethio_premium_trading/screens/catalog_screen.dart';
import 'package:ethio_premium_trading/screens/more_screen.dart';
import 'package:ethio_premium_trading/screens/product_detail_screen.dart';
import 'package:ethio_premium_trading/widgets/app_mobile_header.dart';
import 'package:ethio_premium_trading/widgets/product_card.dart';

Widget _createTestWidget(Widget child, {AppState? state}) {
  final appState = state ?? AppState();
  return ChangeNotifierProvider<AppState>.value(
    value: appState,
    child: MaterialApp(
      home: child,
    ),
  );
}

void main() {
  group('Mobile Header and Settings Screen Tests', () {
    testWidgets('AppMobileHeader has no brand logo container, no lang toggle, no theme toggle', (tester) async {
      await tester.pumpWidget(
        _createTestWidget(
          const Scaffold(
            appBar: AppMobileHeader(title: 'Test Header'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Title is displayed
      expect(find.text('Test Header'), findsOneWidget);

      // Logo container image or text 'EPT' is NOT present in header
      expect(find.text('EPT'), findsNothing);

      // Language toggle ('EN' or 'አማ') is NOT in header
      expect(find.text('አማ'), findsNothing);
      expect(find.text('EN'), findsNothing);

      // Light/Dark mode icons are NOT in header
      expect(find.byIcon(Icons.light_mode_outlined), findsNothing);
      expect(find.byIcon(Icons.dark_mode_outlined), findsNothing);
    });

    testWidgets('MoreScreen contains Theme Mode toggle and Language toggle', (tester) async {
      final appState = AppState();
      await tester.pumpWidget(
        _createTestWidget(const MoreScreen(), state: appState),
      );
      await tester.pumpAndSettle();

      // Find Settings & Preferences section title
      expect(find.text('SETTINGS & PREFERENCES'), findsOneWidget);

      // Find Theme toggle tile
      expect(find.text('Theme (Dark / Light Mode)'), findsOneWidget);
      expect(find.byType(Switch), findsOneWidget);

      // Find Language toggle tile
      expect(find.text('Language (ቋንቋ)'), findsOneWidget);
      expect(find.text('EN -> አማ'), findsOneWidget);

      // Toggle Theme
      final initialDark = appState.isDarkMode;
      await tester.tap(find.text('Theme (Dark / Light Mode)'));
      await tester.pumpAndSettle();
      expect(appState.isDarkMode, equals(!initialDark));

      // Toggle Language
      final initialLang = appState.currentLanguage;
      await tester.tap(find.text('Language (ቋንቋ)'));
      await tester.pumpAndSettle();
      expect(appState.currentLanguage, isNot(equals(initialLang)));
    });
  });

  group('Kuntal and Quantity Selector Tests', () {
    testWidgets('ProductDetailScreen has kuntal input field and increments correctly', (tester) async {
      tester.view.physicalSize = const Size(380, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState();
      await appState.setMobileAppMode(true);

      await tester.pumpWidget(
        _createTestWidget(
          const ProductDetailScreen(productId: 'p-cement-dangote'),
          state: appState,
        ),
      );
      await tester.pumpAndSettle();

      // Verify the kuntal hint / suffix is present
      expect(find.text('Kuntal'), findsWidgets);
      expect(find.text('Write kuntal...'), findsWidgets);

      // Find the kuntal text field in the sticky bar
      final kuntalFieldFinder = find.widgetWithText(TextField, 'Write kuntal...');
      expect(kuntalFieldFinder, findsWidgets);

      // Enter a large kuntal amount e.g. 250
      await tester.enterText(kuntalFieldFinder.first, '250');
      await tester.pumpAndSettle();

      // Dangote Cement price is 1,850 ETB, so 250 * 1,850 = 462,500.00 ETB
      expect(find.textContaining('462,500'), findsWidgets);

      // Test increment button
      final plusFinder = find.byIcon(Icons.add);
      expect(plusFinder, findsWidgets);
      await tester.tap(plusFinder.first);
      await tester.pumpAndSettle();

      // Now 251 * 1,850 = 464,350.00 ETB
      expect(find.textContaining('464,350'), findsWidgets);
    });
  });

  group('2-Column Square Products Screen Tests', () {
    testWidgets('CatalogScreen displays products in 2 columns on mobile screen', (tester) async {
      tester.view.physicalSize = const Size(380, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState();
      await appState.setMobileAppMode(true);

      await tester.pumpWidget(
        _createTestWidget(
          const CatalogScreen(),
          state: appState,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Find product cards rendered
      final productCards = find.byType(ProductCard);
      expect(productCards, findsWidgets);

      // Get positions of first two cards
      final firstCardPos = tester.getTopLeft(productCards.at(0));
      final secondCardPos = tester.getTopLeft(productCards.at(1));

      // With 2 columns, both cards should be in the same row (same Y)
      expect(firstCardPos.dy, equals(secondCardPos.dy));
      // And the second card should be to the right of the first card (larger X)
      expect(secondCardPos.dx, greaterThan(firstCardPos.dx));

      // Check card size is square-like (aspect ratio close to 1)
      final RenderBox cardBox = tester.renderObject(productCards.at(0));
      final width = cardBox.size.width;
      final height = cardBox.size.height;

      // Card width should be around 173px (2 columns on 380px phone)
      expect(width, greaterThan(150));
      expect(width, lessThan(190));
      // Height should be approximately square (height close to width)
      expect(height, greaterThan(140));
      expect(height, lessThan(200));
      expect(height / width, greaterThan(0.85));
      expect(height / width, lessThan(1.20));
    });
  });
}
