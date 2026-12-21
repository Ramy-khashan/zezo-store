import 'package:get_it/get_it.dart';

import '../../config/app_controller/app_controller_bloc.dart';
import '../repository/api_client.dart';
import '../repository/auth_repository.dart';
import '../repository/catalog_repository.dart';
import '../repository/orders_repository.dart';
import '../repository/support_repository.dart';
import '../repository/token_storage.dart';
import 'preference_utils.dart';

final sl = GetIt.instance;

Future<void> initService() async {
  await PreferenceUtils.init();
  sl.registerLazySingleton<PreferenceUtils>(() => PreferenceUtils());
  sl.registerLazySingleton<TokenStorage>(() => TokenStorage());
  await sl<TokenStorage>().load();
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepository(sl(), sl()));
  sl.registerLazySingleton<CatalogRepository>(() => CatalogRepository(sl()));
  sl.registerLazySingleton<OrdersRepository>(() => OrdersRepository(sl()));
  sl.registerLazySingleton<SupportRepository>(() => SupportRepository(sl(), sl()));
  sl.registerLazySingleton<AppControllerBloc>(() => AppControllerBloc(sl(), sl()));
}
