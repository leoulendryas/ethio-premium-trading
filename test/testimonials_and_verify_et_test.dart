import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:ethio_premium_trading/services/review_service.dart';
import 'package:ethio_premium_trading/services/verify_et_service.dart';

void main() {
  group('Testimonials Replacement Verification', () {
    test('Contains all 8 required client testimonials', () {
      final testimonials = ReviewService.getFeaturedTestimonials();
      expect(testimonials.length, equals(8));

      final companyNames = testimonials.map((t) => t.companyOrRole.toLowerCase()).toList();

      // Check all 8 companies exist in companyOrRole
      expect(companyNames.any((c) => c.contains('ovid construction')), isTrue);
      expect(companyNames.any((c) => c.contains('ovid tin and nail')), isTrue);
      expect(companyNames.any((c) => c.contains('tracon real estate')), isTrue);
      expect(companyNames.any((c) => c.contains('beaeka trading')), isTrue);
      expect(companyNames.any((c) => c.contains('sambek real estate')), isTrue);
      expect(companyNames.any((c) => c.contains('eny real estate')), isTrue);
      expect(companyNames.any((c) => c.contains('obm construction')), isTrue);
      expect(companyNames.any((c) => c.contains('dezacon construction')), isTrue);
    });

    test('All testimonials have valid ratings, bilingual comments, and verified status', () {
      final testimonials = ReviewService.getFeaturedTestimonials();
      for (final t in testimonials) {
        expect(t.rating, inInclusiveRange(4.5, 5.0));
        expect(t.commentEn.isNotEmpty, isTrue);
        expect(t.commentAm.isNotEmpty, isTrue);
        expect(t.authorName.isNotEmpty, isTrue);
        expect(t.isVerifiedBuyer, isTrue);
      }
    });
  });

  group('Verify.ET Integration Verification', () {
    test('Supported Ethiopian Banks include CBE, BOA, Telebirr, Awash, Dashen', () {
      final bankIds = VerifyEtService.supportedBanks.map((b) => b.id).toSet();
      expect(bankIds, containsAll(['cbe', 'boa', 'telebirr', 'awash', 'dashen', 'cbebirr', 'siinqee', 'mpesa']));

      final cbe = VerifyEtService.getBank('cbe')!;
      expect(cbe.settlementAccount, equals('1000798561859'));
      expect(cbe.accountHolder, contains('Ethio Premium Trading'));

      final telebirr = VerifyEtService.getBank('telebirr')!;
      expect(telebirr.settlementAccount, equals('0952161601'));
      expect(telebirr.settlementAccount.endsWith('01'), isTrue);
      expect(telebirr.accountHolder, contains('Ethio Premium Trading'));

      final boa = VerifyEtService.getBank('boa')!;
      expect(boa.requiresSuffix, isTrue);
    });

    test('VerifyEtResult parses synchronous 200 response correctly', () {
      final mockJson = {
        'success': true,
        'message': 'Transaction verified successfully.',
        'data': [
          {
            'bank': 'cbe',
            'status': 'success',
            'verified': true,
            'amount': 145000.0,
            'currency': 'ETB',
            'senderName': 'Abebe Bikila',
            'receiverName': 'Ethio Premium Trading S.C.',
            'receiverAccount': '1****7441',
            'referenceNumber': 'FT26EXAMPLE1',
            'receiptNumber': 'fHCxyExampleRcpt1',
            'timestamp': '2026-02-20T12:00:00.000Z',
            'settlementAccountMatch': {
              'matched': true,
              'matchType': 'masked_pattern',
              'matchConfidence': 'high',
              'source': 'account_registry',
              'bank': 'cbe',
              'receiverAccount': '1****7441',
              'matchedSettlementAccount': '1000798561859',
              'reason': 'receiver_mask_matches_visible_digits',
            },
          }
        ],
        'requestId': '550e8400-e29b-41d4-a716-446655440000',
        'verification': {
          'requestId': '550e8400-e29b-41d4-a716-446655440000',
          'processingStatus': 'completed',
          'status': 'success',
          'verified': true,
        }
      };

      final result = VerifyEtResult.fromApiResponse(mockJson);
      expect(result.success, isTrue);
      expect(result.verified, isTrue);
      expect(result.amount, equals(145000.0));
      expect(result.currency, equals('ETB'));
      expect(result.bank, equals('cbe'));
      expect(result.senderName, equals('Abebe Bikila'));
      expect(result.settlementMatched, isTrue);
      expect(result.requestId, equals('550e8400-e29b-41d4-a716-446655440000'));
    });

    test('VerifyEtService sends expected headers and payload to Verify.ET endpoint', () async {
      final mockClient = MockClient((request) async {
        expect(request.url.scheme, equals('https'));
        expect(request.url.host, equals('verify.et'));
        expect(request.url.path, equals('/api/verify'));
        expect(request.url.queryParameters['waitMs'], equals('5000'));
        expect(request.headers['x-api-key'], equals(VerifyEtService.apiKey));
        expect(request.headers['Idempotency-Key'], isNotNull);

        final body = jsonDecode(request.body) as Map<String, dynamic>;
        expect(body['bank'], equals('cbe'));
        expect(body['reference'], equals('fHCxy123456'));
        expect(body['settlementAccount'], equals('1000798561859'));

        return http.Response(
          jsonEncode({
            'success': true,
            'message': 'Transaction verified successfully.',
            'data': [
              {
                'bank': 'cbe',
                'status': 'success',
                'verified': true,
                'amount': 50000,
                'currency': 'ETB',
                'senderName': 'Ovid Construction Site Team',
                'receiverName': 'Ethio Premium Trading S.C.',
                'referenceNumber': 'FT26001234',
                'receiptNumber': 'fHCxy123456',
                'timestamp': '2026-02-20T12:00:00.000Z',
                'settlementAccountMatch': {
                  'matched': true,
                  'matchedSettlementAccount': '1000798561859',
                }
              }
            ],
            'requestId': 'req-test-123',
            'verification': {
              'processingStatus': 'completed',
              'status': 'success',
              'verified': true,
            }
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      });

      final result = await VerifyEtService.verifyTransaction(
        bank: 'cbe',
        reference: 'fHCxy123456',
        client: mockClient,
      );

      expect(result.verified, isTrue);
      expect(result.amount, equals(50000.0));
      expect(result.senderName, equals('Ovid Construction Site Team'));
      expect(result.settlementMatched, isTrue);
      expect(result.requestId, equals('req-test-123'));
    });

    test('VerifyEtService handles queued 202 response and status polling', () async {
      final mockClient = MockClient((request) async {
        if (request.method == 'POST') {
          return http.Response(
            jsonEncode({
              'success': true,
              'message': 'Verification queued.',
              'data': [],
              'requestId': 'req-queued-456',
              'statusUrl': '/api/verify/req-queued-456',
              'verification': {
                'requestId': 'req-queued-456',
                'bank': 'telebirr',
                'processingStatus': 'queued',
                'status': 'pending',
                'verified': false,
              }
            }),
            202,
            headers: {'content-type': 'application/json'},
          );
        } else if (request.method == 'GET' && request.url.path == '/api/verify/req-queued-456') {
          return http.Response(
            jsonEncode({
              'success': true,
              'message': 'Verification status.',
              'data': {
                'requestId': 'req-queued-456',
                'bank': 'telebirr',
                'processingStatus': 'completed',
                'status': 'success',
                'verified': true,
                'amount': 25000,
                'completedAt': '2026-02-20T12:00:02.000Z',
              }
            }),
            200,
            headers: {'content-type': 'application/json'},
          );
        }
        return http.Response('Not Found', 404);
      });

      final result = await VerifyEtService.verifyTransaction(
        bank: 'telebirr',
        reference: 'DET8FJGUJ4',
        pollDelayMs: 0,
        client: mockClient,
      );

      expect(result.verified, isTrue);
      expect(result.bank, equals('telebirr'));
      expect(result.requestId, equals('req-queued-456'));
    });
  });
}
