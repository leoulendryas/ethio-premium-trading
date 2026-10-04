import 'cart_item.dart';

class Order {
  final String orderNumber;
  final String customerName;
  final String phone;
  final String email;
  final String deliveryAddress;
  final String city;
  final String? deliveryNotes;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double vat;
  final double total;
  final String paymentMethod;
  final String paymentReference;
  final DateTime createdAt;
  final String status;
  final String? verificationProvider;
  final String? bankName;
  final String? verifyEtRequestId;
  final bool isBankVerified;

  Order({
    required this.orderNumber,
    required this.customerName,
    required this.phone,
    required this.email,
    required this.deliveryAddress,
    required this.city,
    this.deliveryNotes,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.vat,
    required this.total,
    required this.paymentMethod,
    required this.paymentReference,
    required this.createdAt,
    this.status = 'Confirmed & Processing',
    this.verificationProvider,
    this.bankName,
    this.verifyEtRequestId,
    this.isBankVerified = false,
  });
}
