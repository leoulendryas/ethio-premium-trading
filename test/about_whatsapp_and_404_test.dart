import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:ethio_premium_trading/core/constants/app_strings.dart';
import 'package:ethio_premium_trading/main.dart';
import 'package:ethio_premium_trading/providers/app_state.dart';
import 'package:ethio_premium_trading/screens/about_screen.dart';
import 'package:ethio_premium_trading/screens/not_found_screen.dart';
import 'package:ethio_premium_trading/widgets/floating_whatsapp_button.dart';

void main() {
  group('About Screen Sections Verification', () {
    testWidgets('About Screen displays all 7 requested sections in English', (tester) async {
      tester.view.physicalSize = const Size(1280, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState(initialMobileAppMode: false);
      if (appState.isAmharic) {
        appState.toggleLanguage();
      }

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const MaterialApp(
            home: AboutScreen(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // 1. About Us
      expect(find.text('About Us'.toUpperCase()), findsWidgets);
      expect(find.text('About Ethio Premium Trading'), findsOneWidget);

      // 2. Who We Are
      expect(find.text('Who We Are'), findsOneWidget);
      expect(find.text(AppStrings.get('whoWeAreLead', 'en')), findsOneWidget);

      // 3. Our Mission
      expect(find.text('Our Mission'), findsOneWidget);
      expect(find.text(AppStrings.get('ourMissionDesc', 'en')), findsOneWidget);

      // 4. Our Vision
      expect(find.text('Our Vision'), findsOneWidget);
      expect(find.text(AppStrings.get('ourVisionDesc', 'en')), findsOneWidget);

      // 5. Core Values
      expect(find.text('Core Values'), findsOneWidget);
      expect(find.text(AppStrings.get('valIntegrityTitle', 'en')), findsOneWidget);
      expect(find.text(AppStrings.get('valQualityTitle', 'en')), findsOneWidget);

      // 6. Why Choose Us
      expect(find.text('Why Choose Us'), findsOneWidget);
      expect(find.text(AppStrings.get('wcu1Title', 'en')), findsOneWidget);
      expect(find.text(AppStrings.get('wcu2Title', 'en')), findsOneWidget);

      // 7. Our Commitment to Quality
      expect(find.text('Our Commitment to Quality'), findsOneWidget);
      expect(find.text(AppStrings.get('qualityPillar1Title', 'en')), findsOneWidget);
    });

    testWidgets('About Screen displays all 7 requested sections in Amharic', (tester) async {
      tester.view.physicalSize = const Size(1280, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState(initialMobileAppMode: false);
      if (!appState.isAmharic) {
        appState.toggleLanguage();
      }

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const MaterialApp(
            home: AboutScreen(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // 1. About Us (ስለ እኛ)
      expect(find.text(AppStrings.get('aboutUsTitle', 'am').toUpperCase()), findsWidgets);
      expect(find.text('ስለ ኢትዮ ፕሪሚየም ትሬዲንግ'), findsOneWidget);

      // 2. Who We Are (እኛ ማን ነን?)
      expect(find.text(AppStrings.get('whoWeAreTitle', 'am')), findsOneWidget);

      // 3. Our Mission (ተልዕኳችን)
      expect(find.text(AppStrings.get('ourMissionTitle', 'am')), findsOneWidget);

      // 4. Our Vision (ራዕያችን)
      expect(find.text(AppStrings.get('ourVisionTitle', 'am')), findsOneWidget);

      // 5. Core Values (መሰረታዊ እሴቶቻችን)
      expect(find.text(AppStrings.get('coreValuesTitle', 'am')), findsOneWidget);

      // 6. Why Choose Us (ለምን እኛን ይመርጣሉ?)
      expect(find.text(AppStrings.get('whyChooseUsTitle', 'am')), findsOneWidget);

      // 7. Our Commitment to Quality (ለጥራት ያለን ቁርጠኝነት)
      expect(find.text(AppStrings.get('commitmentToQualityTitle', 'am')), findsOneWidget);
    });
  });

  group('Floating WhatsApp Button Responsiveness & Global Presence', () {
    testWidgets('WhatsApp icon exists on bottom right in the entire app', (tester) async {
      tester.view.physicalSize = const Size(1200, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState(initialMobileAppMode: false);

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const EthioPremiumTradingApp(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // Ensure FloatingWhatsAppButton is rendered
      expect(find.byType(FloatingWhatsAppButton), findsOneWidget);

      // Find the Ink widget of the button
      final inkFinder = find.descendant(
        of: find.byType(FloatingWhatsAppButton),
        matching: find.byType(Ink),
      );
      expect(inkFinder, findsOneWidget);

      // Check desktop size (60.0 x 60.0)
      final RenderBox renderBox = tester.renderObject(inkFinder);
      expect(renderBox.size.width, equals(60.0));
      expect(renderBox.size.height, equals(60.0));

      // Verify position is near bottom right
      final buttonPosition = tester.getTopLeft(inkFinder);
      expect(buttonPosition.dx, greaterThan(900.0));
      expect(buttonPosition.dy, greaterThan(650.0));
    });

    testWidgets('WhatsApp icon is smaller on small phones (<360px)', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState(initialMobileAppMode: false);

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: MaterialApp(
            builder: (context, child) => Stack(
              children: [
                ?child,
                const FloatingWhatsAppButton(),
              ],
            ),
            home: const Scaffold(body: SizedBox.expand()),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(FloatingWhatsAppButton), findsOneWidget);

      final inkFinder = find.descendant(
        of: find.byType(FloatingWhatsAppButton),
        matching: find.byType(Ink),
      );
      expect(inkFinder, findsOneWidget);

      final RenderBox renderBox = tester.renderObject(inkFinder);
      // On small phones, buttonSize is 44.0
      expect(renderBox.size.width, equals(44.0));
      expect(renderBox.size.height, equals(44.0));

      // Positioned on bottom right
      final buttonPosition = tester.getTopLeft(inkFinder);
      expect(buttonPosition.dx, greaterThan(240.0));
    });

    testWidgets('WhatsApp icon on standard mobile (360px - 767px) is 52px', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState(initialMobileAppMode: false);

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: MaterialApp(
            builder: (context, child) => Stack(
              children: [
                ?child,
                const FloatingWhatsAppButton(),
              ],
            ),
            home: const Scaffold(body: SizedBox.expand()),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      final inkFinder = find.descendant(
        of: find.byType(FloatingWhatsAppButton),
        matching: find.byType(Ink),
      );
      expect(inkFinder, findsOneWidget);

      final RenderBox renderBox = tester.renderObject(inkFinder);
      // Standard mobile size is 52.0
      expect(renderBox.size.width, equals(52.0));
      expect(renderBox.size.height, equals(52.0));
    });
  });

  group('Professional 404 Not Found Screen Verification', () {
    testWidgets('Renders NotFoundScreen with 404 code, message, and back buttons', (tester) async {
      tester.view.physicalSize = const Size(1200, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState();

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const MaterialApp(
            home: NotFoundScreen(routePath: '/non-existent-blueprint'),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // Check 404 presence
      expect(find.text('404'), findsOneWidget);
      expect(find.text(AppStrings.get('notFoundBadge', 'en')), findsOneWidget);
      expect(find.text(AppStrings.get('notFoundTitle', 'en')), findsOneWidget);
      expect(find.textContaining('/non-existent-blueprint'), findsOneWidget);

      // Check action buttons
      expect(find.text(AppStrings.get('goBack', 'en')), findsOneWidget);
      expect(find.text(AppStrings.get('backToHome', 'en')), findsOneWidget);
      expect(find.text(AppStrings.get('exploreCatalog', 'en')), findsOneWidget);

      // Check quick product destinations
      expect(find.text(AppStrings.get('quickCatRoofing', 'en')), findsOneWidget);
      expect(find.text(AppStrings.get('quickCatRebar', 'en')), findsOneWidget);
      expect(find.text(AppStrings.get('quickCatCement', 'en')), findsOneWidget);
      expect(find.text(AppStrings.get('chatOnWhatsApp', 'en')), findsOneWidget);
    });

    testWidgets('App navigates to NotFoundScreen when unknown route is requested', (tester) async {
      tester.view.physicalSize = const Size(1200, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState();

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const EthioPremiumTradingApp(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      // Push an unknown route using the navigator
      final navigatorState = tester.state<NavigatorState>(find.byType(Navigator));
      navigatorState.pushNamed('/this-route-does-not-exist');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(NotFoundScreen), findsOneWidget);
      expect(find.text('404'), findsOneWidget);

      // Tapping "Back to Home" navigates back to HomeScreen
      final homeButton = find.text(AppStrings.get('backToHome', 'en'));
      expect(homeButton, findsOneWidget);
      await tester.ensureVisible(homeButton);
      await tester.tap(homeButton);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(NotFoundScreen), findsNothing);
    });
  });
}
