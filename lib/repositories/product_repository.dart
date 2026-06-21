import '../services/api_service.dart';

class ProductRepository {
  final ApiService apiService;

  ProductRepository(this.apiService);

  Future getProducts() async {
    return await apiService.fetchProducts();
  }
}
