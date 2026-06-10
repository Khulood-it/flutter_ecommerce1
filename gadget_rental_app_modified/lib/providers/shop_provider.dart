import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/cache_service.dart';
import '../services/product_api_service.dart';

class CartItem {
  final Product product;
  int days;

  CartItem({
    required this.product,
    this.days = 1,
  });
}

class ShopProvider extends ChangeNotifier {
  final ProductApiService _apiService = ProductApiService();
  final CacheService _cacheService = CacheService();

  List<Product> _products = [];
  List<Product> _favorites = [];
  List<CartItem> _cart = [];

  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _products;
  List<Product> get favorites => _favorites;
  List<CartItem> get cart => _cart;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  int get cartCount {
    int count = 0;
    for (final item in _cart) {
      count += item.days;
    }
    return count;
  }

  int get ordersCount => _cart.length;

  List<String> get categories {
    return _products.map((product) => product.category).toSet().toList();
  }

  List<Product> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }

  Future<void> loadInitialData() async {
    await loadFavorites();
    await loadCart();
    await fetchProducts();
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _apiService.fetchProducts();
    } catch (e) {
      _products = [];
      _errorMessage = 'Unable to load products';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadFavorites() async {
    _favorites = await _cacheService.loadFavorites();
    notifyListeners();
  }

  Future<void> loadCart() async {
    _cart = await _cacheService.loadCart();
    notifyListeners();
  }

  bool isFavorite(Product product) {
    return _favorites.any((item) => item.id == product.id);
  }

  Future<void> toggleFavorite(Product product) async {
    if (isFavorite(product)) {
      _favorites.removeWhere((item) => item.id == product.id);
    } else {
      _favorites.add(product);
    }

    await _cacheService.saveFavorites(_favorites);
    notifyListeners();
  }

  Future<void> addToCart(Product product) async {
    final index = _cart.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      _cart[index].days++;
    } else {
      _cart.add(CartItem(product: product));
    }

    await _cacheService.saveCart(_cart);
    notifyListeners();
  }

  Future<void> increaseDays(Product product) async {
    final index = _cart.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      _cart[index].days++;
      await _cacheService.saveCart(_cart);
      notifyListeners();
    }
  }

  Future<void> decreaseDays(Product product) async {
    final index = _cart.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      if (_cart[index].days > 1) {
        _cart[index].days--;
      } else {
        _cart.removeAt(index);
      }

      await _cacheService.saveCart(_cart);
      notifyListeners();
    }
  }

  Future<void> removeFromCart(Product product) async {
    _cart.removeWhere((item) => item.product.id == product.id);
    await _cacheService.saveCart(_cart);
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (final item in _cart) {
      total += item.product.pricePerDay * item.days;
    }
    return total;
  }

  Future<void> clearCart() async {
    _cart.clear();
    await _cacheService.saveCart(_cart);
    notifyListeners();
  }
}
