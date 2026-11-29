import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/weather_model.dart';
import '../../domain/entities/weather.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather(String city);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  WeatherRemoteDataSourceImpl({
    required this._dioClient,
    required this._apiKey,
  });

  final DioClient _dioClient;
  final String _apiKey;

  @override
  Future<WeatherModel> getCurrentWeather(String city) async {
    try {
      // Fetch current weather and forecast in parallel
      final results = await Future.wait([
        _dioClient.get(
          '/weather',
          queryParameters: {'q': city, 'appid': _apiKey, 'units': 'metric'},
        ),
        _dioClient.get(
          '/forecast',
          queryParameters: {
            'q': city,
            'appid': _apiKey,
            'units': 'metric',
            'cnt': 8, // next 24 hours (3h intervals)
          },
        ),
      ]);

      final currentData = results[0].data;
      final forecastData = results[1].data;

      if (currentData == null) {
        throw const ServerException(message: 'Empty response from server');
      }

      List<HourlyWeather> hourly = [];
      if (forecastData != null) {
        final list = (forecastData['list'] as List<dynamic>?) ?? [];
        hourly = list
            .map((e) =>
                HourlyWeatherModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }

      return WeatherModel.fromCurrentAndForecast(
        currentJson: currentData as Map<String, dynamic>,
        hourly: hourly,
      );
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      final responseData = e.response?.data;
      final message = responseData is Map<String, dynamic> &&
              responseData['message'] != null
          ? responseData['message'].toString()
          : (e.message ?? 'Network error while fetching weather');

      throw ServerException(message: message, statusCode: statusCode);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
