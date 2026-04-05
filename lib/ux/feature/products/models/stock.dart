import 'package:hello_world/ux/feature/products/models/product_item.dart';

class Stock {
  final String categoryName;
  final List<ProductItem> productItems;

  const Stock({
    required this.categoryName,
    required this.productItems,
  });
}