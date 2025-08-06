import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../ models/product_model.dart';


class ProductProvider extends ChangeNotifier {
  List<Product> _users = [];
  List<Product> get user => _users;

  List<Products> _filteredProducts = [];
  List<Products> get filteredProducts => _filteredProducts;

  Future<void> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final productModel = Product.fromJson(data);
        _users = [productModel];
        _filteredProducts = productModel.products ?? [];
        notifyListeners();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      print('Error fetching products: $e');
    }

    notifyListeners();
  }

  void searchProducts(String query) {
    if (_users.isNotEmpty) {
      final products = _users.first.products ?? [];

      if (query.isEmpty) {
        _filteredProducts = products;
      } else {
        _filteredProducts = products
            .where((product) =>
        product.title?.toLowerCase().contains(query.toLowerCase()) ??
            false)
            .toList();
      }
      notifyListeners();
    }
  }
}