import 'dart:math';
import '../models/quote_request.dart';

class QuoteService {
  QuoteService._();

  static final List<QuoteRequest> _quotes = [];

  static String generateQuoteId() {
    final randomDigits = Random().nextInt(8999) + 1000;
    return 'RFQ-2026-$randomDigits';
  }

  static Future<QuoteRequest> submitQuote({
    required String fullName,
    required String phone,
    required String email,
    required String company,
    required String projectType,
    required String quantityScale,
    required String preferredContact,
    required String message,
  }) async {
    // Simulate server submission
    await Future.delayed(const Duration(milliseconds: 600));

    final quote = QuoteRequest(
      id: generateQuoteId(),
      fullName: fullName,
      phone: phone,
      email: email,
      company: company,
      projectType: projectType,
      quantityScale: quantityScale,
      preferredContact: preferredContact,
      message: message,
      createdAt: DateTime.now(),
      status: 'Pending Estimator Review',
    );

    _quotes.add(quote);
    return quote;
  }

  static List<QuoteRequest> getRecentQuotes() => List.unmodifiable(_quotes);
}
