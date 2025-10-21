import 'package:e_commerce_app/model/item_cart.dart';

class FavoriteCartManager {
  static final FavoriteCartManager _instance = FavoriteCartManager._internal();

  factory FavoriteCartManager() => _instance;

  FavoriteCartManager._internal();

  final List<Phone> _cart = [];
  final List<Phone> _cartItems = [];

  List<Phone> get favorites => _cart;
  List<Phone> get cartItems => _cartItems;

  void toggleFavorite(Phone phone) {
    if (_cart.contains(phone)) {
      _cart.remove(phone);
    } else {
      _cart.add(phone);
    }
  }

  void addToCart(Phone phone) {
    if (!_cartItems.contains(phone)) {
      _cartItems.add(phone);
    }
  }

  void removeFromFavorites(Phone phone) {
    _cart.remove(phone);
  }

  bool isFavorite(Phone phone) => _cart.contains(phone);
}
