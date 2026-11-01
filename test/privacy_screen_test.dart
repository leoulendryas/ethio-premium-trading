import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ethio_premium_trading/providers/app_state.dart';
import 'package:ethio_premium_trading/screens/privacy_screen.dart';
import 'package:ethio_premium_trading/main.dart';

Widget _createTestWidget({AppState? state}) {
  final appState = state ?? AppState();
  return ChangeNotifierProvider<AppState>.value(
    value: appState,
    child: const EthioPremiumTradingApp(),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Privacy Policy Screen & Route Tests', () {
    testWidgets('PrivacyScreen renders title and package name in English', (tester) async {
      final appState = AppState();
      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const MaterialApp(
            home: PrivacyScreen(),
          ),
        ),
      );
      await tester.pump();

      // Verify identification and Play Store details
      expect(find.text('Privacy Policy'), findsWidgets);
      expect(find.text('com.ethiopremium.ethio_premium_construction'), findsWidgets);
      expect(find.text('Ethio Premium Trading S.C.'), findsWidgets);
      expect(find.textContaining('sales@ethiopremiumtrading.com'), findsWidgets);
      expect(find.textContaining('0952161601'), findsWidgets);
    });

    testWidgets('PrivacyScreen renders correctly in Amharic', (tester) async {
      final appState = AppState();
      await appState.toggleLanguage(); // Switch to Amharic

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const MaterialApp(
            home: PrivacyScreen(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('የግላዊነት እና የደህንነት ፖሊሲ'), findsWidgets);
      expect(find.text('com.ethiopremium.ethio_premium_construction'), findsWidgets);
      expect(find.textContaining('0952161601'), findsWidgets);
    });

    testWidgets('App router navigates to PrivacyScreen via /privacy route', (tester) async {
      await tester.pumpWidget(_createTestWidget());
      await tester.pump();

      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      navigator.pushNamed('/privacy');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byType(PrivacyScreen), findsOneWidget);
    });
  });
}
