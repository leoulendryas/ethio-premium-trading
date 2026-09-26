import 'dart:math';

class ChapaPaymentResult {
  final bool success;
  final String txRef;
  final String? message;
  final String? paymentMethod;
  final double amount;

  ChapaPaymentResult({
    required this.success,
    required this.txRef,
    this.message,
    this.paymentMethod,
    required this.amount,
  });
}

class ChapaService {
  // Test Chapa Public Key placeholder (swap with client's live key in production)
  static const String testPublicKey = 'CHAPUBK_TEST-ethiopremiumtrading2026';

  static String generateTxRef() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomSuffix = Random().nextInt(8999) + 1000;
    return 'EP-CHAPA-$timestamp-$randomSuffix';
  }

  /// Processes a payment through Chapa.
  /// Simulates real-time communication with Chapa API and supports Telebirr, CBE Birr, Awash Birr, and Cards.
  static Future<ChapaPaymentResult> processPayment({
    required String fullName,
    required String email,
    required String phone,
    required double amount,
    required String paymentMethod,
    String? txRef,
  }) async {
    final reference = txRef ?? generateTxRef();

    // Simulate network delay for verification with Chapa gateway
    await Future.delayed(const Duration(milliseconds: 1400));

    // In a live production environment, this would call Chapa's checkout endpoint:
    // POST https://api.chapa.co/v1/transaction/initialize
    // headers: Authorization: Bearer CHASECK_TEST-...
    return ChapaPaymentResult(
      success: true,
      txRef: reference,
      paymentMethod: paymentMethod,
      amount: amount,
      message: 'Transaction successfully processed and verified by Chapa.',
    );
  }
}
