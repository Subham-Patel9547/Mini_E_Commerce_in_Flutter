import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../repositories/product_repository.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepository repository;

  ProductViewModel(this.repository);

  List<Product> products = [];

  bool isLoading = false;

  Future<void> getProducts() async {
    try {
      isLoading = true;
      notifyListeners();

      products = await repository.getProducts();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
