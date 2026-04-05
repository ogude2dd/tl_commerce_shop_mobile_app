import 'package:hello_world/ux/feature/products/models/product_item.dart';
import 'package:hello_world/ux/feature/products/models/stock.dart';

List<Stock> stock = [
  Stock(categoryName: "Sneakers", productItems: sneakers),
  Stock(categoryName: "Shirts", productItems: shirts),
  Stock(categoryName: "Bags", productItems: []),
  Stock(categoryName: "Shoes", productItems: []),
  Stock(categoryName: "Dresses", productItems: []),
  Stock(categoryName: "Laptops", productItems: []),
  Stock(categoryName: "Furniture", productItems: []),
];

const List<ProductItem> sneakers = [
  ProductItem(
    id: 0,
    name: "Nike Air Jordan - Blue, Black & White",
    price: 120.0,
    imageLocation: "assets/images/sneakers/sneaker_1.png",
  ),
  ProductItem(
    id: 1,
    name: "Nike Huarache Pro - Multicolored",
    price: 110.0,
    imageLocation: "assets/images/sneakers/sneaker_2.png",
  ),
  ProductItem(
    id: 2,
    name: "Nike Air Jordan - Red, Black & White",
    price: 125.0,
    imageLocation: "assets/images/sneakers/sneaker_3.png",
  ),
  ProductItem(
    id: 3,
    name: "Nike Runner Pro - Lemon Green",
    price: 100.0,
    imageLocation: "assets/images/sneakers/sneaker_4.png",
  ),
  ProductItem(
    id: 4,
    name: "Nike Air Force 1 - Off White",
    price: 130.0,
    imageLocation: "assets/images/sneakers/sneaker_5.png",
  ),
  ProductItem(
    id: 5,
    name: "Nike Air Force 1 - Multicolored",
    price: 135.0,
    imageLocation: "assets/images/sneakers/sneaker_6.png",
  ),
  ProductItem(
    id: 6,
    name: "Nike Air Force 1 - Black and White",
    price: 125.0,
    imageLocation: "assets/images/sneakers/sneaker_7.png",
  ),
  ProductItem(
    id: 7,
    name: "Nike Huarache - Black and White",
    price: 115.0,
    imageLocation: "assets/images/sneakers/sneaker_8.png",
  ),
  ProductItem(
    id: 8,
    name: "Vans Men’s Sneaker - Red",
    price: 90.0,
    imageLocation: "assets/images/sneakers/sneaker_9.png",
  ),
  ProductItem(
    id: 9,
    name: "Nike Air Jordan - Blue",
    price: 118.0,
    imageLocation: "assets/images/sneakers/sneaker_10.png",
  ),
  ProductItem(
    id: 10,
    name: "Nike Air Jordan 2",
    price: 140.0,
    imageLocation: "assets/images/sneakers/sneaker_11.png",
  ),
  ProductItem(
    id: 11,
    name: "Jordan 6 Sneaker - White",
    price: 150.0,
    imageLocation: "assets/images/sneakers/sneaker_12.png",
  ),
];

const List<ProductItem> shirts = [
  ProductItem(
    id: 12,
    name: "Armani Casual Long Sleeve Shirt",
    price: 60.0,
    imageLocation: "assets/images/shirts/shirt_1.png",
  ),
  ProductItem(
    id: 13,
    name: "Denim Casual Long Sleeve Shirt",
    price: 55.0,
    imageLocation: "assets/images/shirts/shirt_2.png",
  ),
  ProductItem(
    id: 14,
    name: "JianXing Original T-Shirt",
    price: 40.0,
    imageLocation: "assets/images/shirts/shirt_3.png",
  ),
  ProductItem(
    id: 15,
    name: "Yogon Short Sleeve Shirt",
    price: 35.0,
    imageLocation: "assets/images/shirts/shirt_4.png",
  ),
  ProductItem(
    id: 16,
    name: "Yehwey Casual T-Shirt - Black",
    price: 38.0,
    imageLocation: "assets/images/shirts/shirt_5.png",
  ),
  ProductItem(
    id: 17,
    name: "Brandless Casual Shirt for Men",
    price: 30.0,
    imageLocation: "assets/images/shirts/shirt_6.png",
  ),
  ProductItem(
    id: 18,
    name: "Unisex Casual Shirt",
    price: 32.0,
    imageLocation: "assets/images/shirts/shirt_7.png",
  ),
  ProductItem(
    id: 19,
    name: "Denim 2-in-1 T-Shirts - Black & White",
    price: 45.0,
    imageLocation: "assets/images/shirts/shirt_8.png",
  ),
  ProductItem(
    id: 20,
    name: "Denim T-Shirt 3-in-1",
    price: 50.0,
    imageLocation: "assets/images/shirts/shirt_9.png",
  ),
  ProductItem(
    id: 21,
    name: "Casual Silk T-Shirt",
    price: 48.0,
    imageLocation: "assets/images/shirts/shirt_10.png",
  ),
  ProductItem(
    id: 22,
    name: "Balenciaga 3-in-1 T-Shirt",
    price: 80.0,
    imageLocation: "assets/images/shirts/shirt_11.png",
  ),
  ProductItem(
    id: 23,
    name: "Summer Short Sleeve Shirt",
    price: 28.0,
    imageLocation: "assets/images/shirts/shirt_12.png",
  ),
];
