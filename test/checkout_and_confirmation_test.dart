import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:ethio_premium_trading/models/order.dart';
import 'package:ethio_premium_trading/providers/app_state.dart';
import 'package:ethio_premium_trading/screens/order_confirmation_screen.dart';

void main() {
  group('OrderConfirmationScreen & Pay After Checkout Verification', () {
    testWidgets('Shows Telebirr (ending with 01) and CBE (1000798561859) settlement details', (tester) async {
      tester.view.physicalSize = const Size(1280, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState();
      final pendingOrder = Order(
        orderNumber: 'EP-45192',
        customerName: 'Abebe Kebede',
        phone: '+251 911 223 344',
        email: 'abebe@example.com',
        deliveryAddress: 'Bole Bulbula Site',
        city: 'Addis Ababa',
        items: [],
        subtotal: 100000.0,
        deliveryFee: 0.0,
        vat: 15000.0,
        total: 115000.0,
        paymentMethod: 'Telebirr (0952161601) / CBE (1000798561859)',
        paymentReference: 'PENDING-EP-45192',
        createdAt: DateTime.now(),
        isBankVerified: false,
      );

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: MaterialApp(
            home: OrderConfirmationScreen(order: pendingOrder),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Check Order Reference
      expect(find.text('EP-45192'), findsWidgets);
      expect(find.text('PENDING-EP-45192'), findsOneWidget);

      // Check Telebirr Details
      expect(find.text('TELEBIRR'), findsWidgets);
      expect(find.text('0952161601'), findsOneWidget);

      // Check CBE Details
      expect(find.text('CBE'), findsWidgets);
      expect(find.text('1000798561859'), findsOneWidget);

      // Check Corporate Holder
      expect(find.text('Ethio Premium Trading PLC'), findsWidgets);

      // Check Verify.ET receipt verification button
      expect(find.text('Verify Bank Receipt via Verify.ET'), findsOneWidget);
      expect(find.byIcon(Icons.verified), findsWidgets);
    });

    testWidgets('Displays verified badge when order is verified via Verify.ET', (tester) async {
      tester.view.physicalSize = const Size(1280, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final appState = AppState();
      final verifiedOrder = Order(
        orderNumber: 'EP-88219',
        customerName: 'Derba Project Manager',
        phone: '+251 952 161 601',
        email: 'pm@derbaproject.et',
        deliveryAddress: 'CMC Ayat Site',
        city: 'Addis Ababa',
        items: [],
        subtotal: 200000.0,
        deliveryFee: 0.0,
        vat: 30000.0,
        total: 230000.0,
        paymentMethod: 'Bank Transfer (Commercial Bank of Ethiopia)',
        paymentReference: 'FT2698124982',
        createdAt: DateTime.now(),
        isBankVerified: true,
        verificationProvider: 'Verify.ET',
        bankName: 'Commercial Bank of Ethiopia',
      );

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: MaterialApp(
            home: OrderConfirmationScreen(order: verifiedOrder),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('EP-88219'), findsWidgets);
      expect(find.text('FT2698124982'), findsOneWidget);
      expect(find.text('Verified by Verify.ET · Ethiopian Bank API Engine'), findsOneWidget);
    });
  });
}
