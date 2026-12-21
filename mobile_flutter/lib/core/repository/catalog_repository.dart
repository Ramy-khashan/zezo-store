import 'api_client.dart';
import 'api_exception.dart';
import 'models/catalog_models.dart';

class CatalogRepository {
  CatalogRepository(this._api);
  final ApiClient _api;

  Future<List<Category>> categories() => guard(() async {
        final res = await _api.dio.get('/categories', queryParameters: {'limit': 100});
        return (res.data['data'] as List).map((e) => Category.fromJson(e)).toList();
      });

  Future<List<Product>> products({String? search, String? categoryId, bool featured = false, int limit = 20}) => guard(() async {
        final res = await _api.dio.get('/products', queryParameters: {
          'limit': limit,
          if (search != null && search.isNotEmpty) 'search': search,
          if (categoryId != null) 'categoryId': categoryId,
          if (featured) 'featured': true,
        });
        return (res.data['data'] as List).map((e) => Product.fromJson(e)).toList();
      });

  Future<Product> product(String id) => guard(() async => Product.fromJson((await _api.dio.get('/products/$id')).data));

  Future<List<Product>> productsByIds(Iterable<String> ids) => Future.wait(ids.map(product));

  Future<List<PromoBanner>> banners() => guard(() async {
        final res = await _api.dio.get('/banners');
        final list = (res.data['data'] as List).map((e) => PromoBanner.fromJson(e)).toList();
        return list..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      });
}
