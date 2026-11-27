import 'package:get_it/get_it.dart';
import '../../features/weather/data/datasources/weather_remote_data_source.dart';
import '../../features/weather/data/repo/weather_repository_impl.dart';
import '../../features/weather/domain/repositories/weather_repository.dart';
import '../../features/weather/domain/usecases/get_current_weather.dart';
import '../../features/weather/presentation/bloc/weather_bloc.dart';
import '../network/dio_client.dart';

final GetIt sl = GetIt.instance;

Future<void> init({String baseUrl = '', String apiKey = ''}) async {
  sl.registerFactory(() => WeatherBloc(getCurrentWeather: sl()));

  sl.registerLazySingleton(() => GetCurrentWeather(sl()));

  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(dioClient: sl(), apiKey: apiKey),
  );

  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(() => DioClient(baseUrl: baseUrl));
  }
}
