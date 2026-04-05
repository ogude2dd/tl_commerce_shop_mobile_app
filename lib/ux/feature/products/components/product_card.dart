import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hello_world/ux/feature/products/models/cart_product.dart';
import 'package:hello_world/ux/feature/products/models/product_item.dart';
import 'package:hello_world/ux/shared/app_view_models.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.productItem,
    required this.onAddToCart,
    this.quantityInCart = 0,
  });

  final ProductItem productItem;
  final VoidCallback onAddToCart;
  final int quantityInCart;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsGeometry.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 0),
            blurRadius: 4,
            spreadRadius: 0,
            color: Color(0xFFD8D8DD),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.maxFinite,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              child: Image(
                image: AssetImage(productItem.imageLocation),
                height: 160,
                fit: BoxFit.cover,
              ),
            ),
          ),

          //
          SizedBox(height: 10),

          //
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              children: [
                Text(
                  productItem.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                SizedBox(height: 4),

                //
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "GHS ${productItem.price}",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, size: 16),

                        SizedBox(width: 2),

                        Text("5"),
                      ],
                    ),
                  ],
                ),

                //
                SizedBox(height: 14),

                //
                SizedBox(
                  width: double.maxFinite,
                  child: ValueListenableBuilder(
                    valueListenable: appViewModels.cartViewModel.cart,
                    builder: (context, cart, _) {
                      CartProduct? cartProduct = appViewModels
                          .cartViewModel
                          .cart
                          .value
                          .firstWhere(
                            (element) => element.item?.id == productItem.id,
                            orElse: () => CartProduct(),
                          );

                      if (cartProduct.quantity > 0) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {
                                appViewModels.cartViewModel.removeItemFromCart(
                                  productItem,
                                );
                              },
                              style: TextButton.styleFrom(
                                backgroundColor: Color(0xFFEAF1FC),
                                shape: CircleBorder(
                                  side: BorderSide(color: Color(0xFF2976E3)),
                                ),
                              ),
                              child: SvgPicture.asset(
                                "assets/icons/minus.svg",
                                height: 18,
                                width: 18,
                              ),
                            ),

                            //
                            Text(cartProduct.quantity.toString()),

                            //
                            TextButton(
                              onPressed: () {
                                appViewModels.cartViewModel.addItemToCart(
                                  productItem,
                                );
                              },
                              style: TextButton.styleFrom(
                                backgroundColor: Color(0xFF2976E3),
                                shape: CircleBorder(
                                  side: BorderSide(color: Color(0xFF2976E3)),
                                ),
                              ),
                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ],
                        );
                      }

                      return ElevatedButton(
                        onPressed: () {
                          appViewModels.cartViewModel.addItemToCart(
                            productItem,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF2976E3),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        child: Text("Add to Cart"),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
