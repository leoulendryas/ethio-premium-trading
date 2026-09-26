import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:ethio_premium_trading/main.dart';
import 'package:ethio_premium_trading/providers/app_state.dart';

void main() {
  testWidgets('Ethio Premium Trading App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(),
        child: const EthioPremiumTradingApp(),
      ),
    );

    // Initial pump
    await tester.pump();
    expect(find.byType(EthioPremiumTradingApp), findsOneWidget);
  });
}
