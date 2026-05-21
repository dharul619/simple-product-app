import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> products = [];
  bool isLoading = false;

  Future<void> getProducts() async {
    isLoading = true;
    notifyListeners();

    try {
      products = await ApiService.fetchProducts();
    } catch (e) {
      print(e);
    }

    isLoading = false;
    notifyListeners();
  }

  void toggleFavorite(int productId) {
    final product = products.firstWhere(
      (p) => p.id == productId,
      orElse: () => Product(id: 0, title: '', image: ''),
    );

    if (product.id != 0) {
      product.isFavorite = !product.isFavorite;
      notifyListeners();
    }
  }

  List<Product> getFavorites() {
    return products.where((p) => p.isFavorite).toList();
  }
}
