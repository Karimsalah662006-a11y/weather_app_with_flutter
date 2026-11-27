import 'package:get_it/get_it.dart';
import '../network/dio_client.dart';
import '../../features/weather/domain/usecases/get_current_weather.dart';
/// Global Service Locator instance shared across the application.
final GetIt sl = GetIt.instance;

/// Initializes all core services and feature dependency graphs.
///
/// Must be awaited in `main()` before `runApp(...)`.
Future<void> init({String baseUrl = ''}) async {
  // ===========================================================================
  // Features
  // ===========================================================================
  sl.registerLazySingleton(()=> GetCurrentWeather(sl()));
  //   // Feature: <FeatureName>
  //   // BLoC / Cubit -> registerFactory (fresh instance per screen lifecycle)
  //   // sl.registerFactory(() => SampleBloc(getSampleUseCase: sl()));
  //   //
  //   // UseCases -> registerLazySingleton
  //   // sl.registerLazySingleton(() => GetSampleUseCase(sl()));
  //   //
  //   // Repository -> registerLazySingleton (bind abstract contract to impl)
  //   // sl.registerLazySingleton<SampleRepository>(
  //   //   () => SampleRepositoryImpl(remoteDataSource: sl()),
  //   // );
  //   //
  //   // DataSources -> registerLazySingleton
  //   // sl.registerLazySingleton<SampleRemoteDataSource>(
  //   //   () => SampleRemoteDataSourceImpl(dioClient: sl()),
  //   // );

  // ===========================================================================
  // Core
  // ===========================================================================
  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(() => DioClient(baseUrl: baseUrl));
  }

  // ===========================================================================
  // External
  // ===========================================================================
  // Register external SDKs or storage engines here (e.g., SharedPreferences,
  // Hive boxes, Firebase instances).
}
