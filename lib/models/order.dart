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

  Order copyWith({
    String? orderNumber,
    String? customerName,
    String? phone,
    String? email,
    String? deliveryAddress,
    String? city,
    String? deliveryNotes,
    List<CartItem>? items,
    double? subtotal,
    double? deliveryFee,
    double? vat,
    double? total,
    String? paymentMethod,
    String? paymentReference,
    DateTime? createdAt,
    String? status,
    String? verificationProvider,
    String? bankName,
    String? verifyEtRequestId,
    bool? isBankVerified,
  }) {
    return Order(
      orderNumber: orderNumber ?? this.orderNumber,
      customerName: customerName ?? this.customerName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      city: city ?? this.city,
      deliveryNotes: deliveryNotes ?? this.deliveryNotes,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      vat: vat ?? this.vat,
      total: total ?? this.total,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentReference: paymentReference ?? this.paymentReference,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      verificationProvider: verificationProvider ?? this.verificationProvider,
      bankName: bankName ?? this.bankName,
      verifyEtRequestId: verifyEtRequestId ?? this.verifyEtRequestId,
      isBankVerified: isBankVerified ?? this.isBankVerified,
    );
  }
}
