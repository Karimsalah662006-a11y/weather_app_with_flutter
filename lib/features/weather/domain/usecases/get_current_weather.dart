import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/weather.dart';
import '../repositories/weather_repository.dart';

class GetCurrentWeather {
  final WeatherRepository repository;

  const GetCurrentWeather(this.repository);

  Future<Either<Failure, Weather>> call(String cityName) {
    return repository.getCurrentWeather(cityName);
  }
}
