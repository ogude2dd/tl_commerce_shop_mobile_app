import 'package:hello_world/ux/feature/products/models/product_item.dart';

class CartProduct {
  final ProductItem? item;
  final int quantity;

  const CartProduct({
    this.item,
    this.quantity = 0,
  });

  CartProduct copyWith({
    ProductItem? item,
    int? quantity,
  }) {
    return CartProduct(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
    );
  }
}