import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

/// Initialize dependency injection container
Future<void> initDependencies() async {
  // TODO: Register data sources
  // Example:
  // getIt.registerLazySingleton<ProductRemoteDataSource>(
  //   () => ProductRemoteDataSourceImpl(),
  // );

  // TODO: Register repositories
  // Example:
  // getIt.registerLazySingleton<ProductRepository>(
  //   () => ProductRepositoryImpl(
  //     remoteDataSource: getIt(),
  //   ),
  // );

  // TODO: Register use cases
  // Example:
  // getIt.registerLazySingleton(() => GetProducts(getIt()));
  // getIt.registerLazySingleton(() => CreateProduct(getIt()));
  // getIt.registerLazySingleton(() => UpdateProduct(getIt()));
  // getIt.registerLazySingleton(() => DeleteProduct(getIt()));

  // TODO: Register cubits/blocs
  // Example:
  // getIt.registerFactory(
  //   () => ProductsCubit(
  //     getProducts: getIt(),
  //     createProduct: getIt(),
  //     updateProduct: getIt(),
  //     deleteProduct: getIt(),
  //   ),
  // );
}
