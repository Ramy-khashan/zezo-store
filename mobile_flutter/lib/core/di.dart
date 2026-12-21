import '../features/auth/data/auth_repository.dart';
import '../features/catalog/data/catalog_repository.dart';
import '../features/orders/data/orders_repository.dart';
import 'network/api_client.dart';
import 'storage/token_storage.dart';

/// Very small service locator. Swap for get_it if the app grows.
late final TokenStorage tokenStorage;
late final ApiClient apiClient;
late final AuthRepository authRepository;
late final CatalogRepository catalogRepository;
late final OrdersRepository ordersRepository;

Future<void> setupDependencies() async {
  tokenStorage = TokenStorage();
  apiClient = ApiClient(tokenStorage);
  authRepository = AuthRepository(apiClient, tokenStorage);
  catalogRepository = CatalogRepository(apiClient);
  ordersRepository = OrdersRepository(apiClient);
}
