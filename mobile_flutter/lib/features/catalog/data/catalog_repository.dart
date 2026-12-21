import '../../../core/network/api_client.dart';
import 'models.dart';

class CatalogRepository {
  CatalogRepository(this._api);
  final ApiClient _api;

  Future<List<Category>> categories() async {
    final res = await _api.dio.get('/categories', queryParameters: {'limit': 100});
    return (res.data['data'] as List).map((e) => Category.fromJson(e)).toList();
  }

  Future<List<Product>> products({String? search, int page = 1}) async {
    final res = await _api.dio.get('/products', queryParameters: {
      'page': page,
      'limit': 20,
      if (search != null && search.isNotEmpty) 'search': search,
    });
    return (res.data['data'] as List).map((e) => Product.fromJson(e)).toList();
  }

  Future<Product> product(String id) async => Product.fromJson((await _api.dio.get('/products/$id')).data);

  Future<List<Map<String, dynamic>>> banners() async {
    final res = await _api.dio.get('/banners');
    return (res.data['data'] as List).cast<Map<String, dynamic>>();
  }
}
