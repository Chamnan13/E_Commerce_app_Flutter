import 'package:e_commerce_app/model/item_cart.dart';

class CartItem {
  final Phone product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}
