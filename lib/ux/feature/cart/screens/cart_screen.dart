import 'package:flutter/material.dart';
import 'package:hello_world/ux/feature/cart/components/cart_item.dart';
import 'package:hello_world/ux/feature/checkout/screens/checkout_screen.dart';
import 'package:hello_world/ux/feature/products/components/app_bar_action.dart';
import 'package:hello_world/ux/shared/app_view_models.dart';
import 'package:hello_world/ux/shared/primary_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
        leading: GestureDetector(
          child: Icon(Icons.chevron_left_rounded, color: Colors.black),
          onTap: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "My Cart",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          AppBarAction(
            icon: Icon(Icons.delete_forever, color: Colors.red),
            onTap: () {},
          ),

          //
          SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: ListView(
                children: [
                  ...appViewModels.cartViewModel.cart.value.map((cartItem) {
                    return CartItem(cartProduct: cartItem);
                  }),
                ],
              ),
            ),
          ),

          SizedBox(height: 12),

          //
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, -6),
                  blurRadius: 20,
                  spreadRadius: -10,
                  color: Color(0xFFF2F2F4),
                ),
              ],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            padding: EdgeInsets.only(top: 28, left: 16, right: 16, bottom: 16),
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter Discount Code",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFFD8D8DD)),
                    ),
                    hintStyle: TextStyle(fontSize: 14),
                  ),
                ),

                SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Subtotal",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF98989F),
                        ),
                      ),
                      Text(
                        "GHS ${appViewModels.cartViewModel.subtotal}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF98989F),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Fees",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF98989F),
                        ),
                      ),
                      Text(
                        "GHS ${appViewModels.cartViewModel.fees}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF98989F),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Divider(color: Color(0xFFE5E5E9)),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total", style: TextStyle(fontSize: 12)),
                      Text(
                        "GHS ${appViewModels.cartViewModel.totalCartPrice}",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24),

                PrimaryButton(
                  buttonText: "Checkout",
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => CheckoutScreen()),
                    );
                  },
                ),

                //
                SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
