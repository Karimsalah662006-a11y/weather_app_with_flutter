import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_data_source.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  WeatherRepositoryImpl({required this._remoteDataSource});

  final WeatherRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, Weather>> getCurrentWeather(String city) async {
    try {
      final weather = await _remoteDataSource.getCurrentWeather(city);
      return Right(weather);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
