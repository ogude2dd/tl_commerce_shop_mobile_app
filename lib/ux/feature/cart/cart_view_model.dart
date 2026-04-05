import 'package:flutter/cupertino.dart';
import 'package:hello_world/ux/feature/products/models/cart_product.dart';
import 'package:hello_world/ux/feature/products/models/product_item.dart';

// Newly added
class CartViewModel {
  CartViewModel();

  ValueNotifier<List<CartProduct>> cart = ValueNotifier([]);

  void addItemToCart(ProductItem item) {
    bool productExistsInCart = cart.value.any(
      (element) => element.item?.id == item.id,
    );

    if (productExistsInCart) {
      var cartProduct = cart.value.firstWhere(
        (element) => element.item?.id == item.id,
      );

      cartProduct = cartProduct.copyWith(quantity: cartProduct.quantity + 1);

      List<CartProduct> newCartList = [];
      for (var element in cart.value) {
        if (element.item?.id == item.id) {
          newCartList.add(cartProduct);
          continue;
        }
        newCartList.add(element);
      }

      cart.value = newCartList;
      return;
    }

    cart.value = [...cart.value, CartProduct(item: item, quantity: 1)];
  }

  void removeItemFromCart(ProductItem item) {
    bool productExistsInCart = cart.value.any(
      (element) => element.item?.id == item.id,
    );

    if (productExistsInCart) {
      var cartProduct = cart.value.firstWhere(
        (element) => element.item?.id == item.id,
      );

      if (cartProduct.quantity == 1) {
        cart.value.removeWhere((element) => element.item?.id == item.id);

        List<CartProduct> newCartList = [];
        for (var element in cart.value) {
          if (element.item?.id == item.id) continue;
          newCartList.add(element);
        }

        cart.value = newCartList;

        return;
      }

      cartProduct = cartProduct.copyWith(quantity: cartProduct.quantity - 1);

      List<CartProduct> newCartList = [];
      for (var element in cart.value) {
        if (element.item?.id == item.id) {
          newCartList.add(cartProduct);
          continue;
        }
        newCartList.add(element);
      }

      cart.value = newCartList;
    }
  }

  double get totalCartPrice => subtotal + fees;

  double get fees => 100;

  double get subtotal => cart.value.fold(
    0,
    (previousValue, element) =>
        previousValue + ((element.item?.price ?? 0) * element.quantity),
  );
}
