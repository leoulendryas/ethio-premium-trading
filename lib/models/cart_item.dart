import 'product.dart';

class CartItem {
  final Product product;
  int quantity;
  final String? selectedColor;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.selectedColor,
  });

  double get unitPrice => product.hasDiscount ? product.discountedPriceEtb : product.priceEtb;

  double get totalPrice => unitPrice * quantity;

  CartItem copyWith({
    Product? product,
    int? quantity,
    String? selectedColor,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      selectedColor: selectedColor ?? this.selectedColor,
    );
  }

  Map<String, dynamic> toJson() => {
        'productId': product.id,
        'quantity': quantity,
        'selectedColor': selectedColor,
      };
}
