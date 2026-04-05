import 'package:flutter/material.dart';
import 'package:hello_world/ux/feature/cart/screens/cart_screen.dart';
import 'package:hello_world/ux/feature/products/components/app_bar_action.dart';
import 'package:hello_world/ux/feature/products/components/category_chip.dart';
import 'package:hello_world/ux/feature/products/components/product_card.dart';
import 'package:hello_world/ux/feature/products/models/stock.dart';
import 'package:hello_world/ux/feature/products/products_data.dart';
import 'package:hello_world/ux/shared/app_view_models.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<int> cartItems = [];
  int selectedCategoryIndex = 0;
  Stock? currentStock;

  @override
  void initState() {
    currentStock = stock.first;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: false,
        elevation: 0.3,
        backgroundColor: Colors.white,
        title: Text(
          "Home",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: Center(
          child: Image(
            image: AssetImage("assets/images/app_logo.png"),
            height: 35,
            width: 35,
          ),
        ),
        actions: [
          AppBarAction(
            icon: Icon(Icons.notifications, color: Colors.black, size: 20),
            onTap: () {},
          ),

          //
          SizedBox(width: 12),

          ValueListenableBuilder(
            valueListenable: appViewModels.cartViewModel.cart,
            builder: (context, cart, _) {
              return AppBarAction(
                icon: Icon(Icons.shopping_cart, color: Colors.black, size: 20),
                itemCount: cart.length,
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => CartScreen()));
                },
              );
            },
          ),

          SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              itemCount: stock.length,
              itemBuilder: (context, index) {
                return CategoryChip(
                  categoryName: stock[index].categoryName,
                  isSelected:
                      currentStock?.categoryName == stock[index].categoryName,
                  onTap: () {
                    setState(() {
                      currentStock = stock[index];
                    });
                  },
                );
              },
            ),
          ),

          //
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 6),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                mainAxisExtent: 317,
                maxCrossAxisExtent: MediaQuery.sizeOf(context).width / 2,
              ),
              itemCount: currentStock?.productItems.length ?? 0,
              itemBuilder: (context, index) {
                return ProductCard(
                  productItem: (currentStock?.productItems ?? [])[index],
                  onAddToCart: () {
                    // newly added
                    appViewModels.cartViewModel.addItemToCart(
                      (currentStock?.productItems ?? [])[index],
                    );

                    print(appViewModels.cartViewModel.cart.value);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
