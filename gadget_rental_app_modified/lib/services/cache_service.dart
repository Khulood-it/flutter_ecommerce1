import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';
import '../providers/shop_provider.dart';

class CacheService {
  static const String favoritesKey = 'favorite_products';
  static const String cartKey = 'cart_products';

  Future<void> saveFavorites(List<Product> favorites) async {
    final prefs = await SharedPreferences.getInstance();

    final data = favorites.map((product) => product.toJson()).toList();

    await prefs.setString(
      favoritesKey,
      jsonEncode(data),
    );
  }

  Future<List<Product>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedData = prefs.getString(favoritesKey);

    if (cachedData == null) {
      return [];
    }

    final List decodedData = jsonDecode(cachedData);

    return decodedData
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveCart(List<CartItem> cart) async {
    final prefs = await SharedPreferences.getInstance();

    final data = cart.map((item) {
      return {
        'product': item.product.toJson(),
        'days': item.days,
      };
    }).toList();

    await prefs.setString(
      cartKey,
      jsonEncode(data),
    );
  }

  Future<List<CartItem>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedData = prefs.getString(cartKey);

    if (cachedData == null) {
      return [];
    }

    final List decodedData = jsonDecode(cachedData);

    return decodedData.map((item) {
      final productJson = item['product'] as Map<String, dynamic>;
      final days = item['days'] as int;

      return CartItem(
        product: Product.fromJson(productJson),
        days: days,
      );
    }).toList();
  }
}
