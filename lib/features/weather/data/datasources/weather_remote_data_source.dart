import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../model/weather_model.dart';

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

  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  @override
  Future<WeatherModel> getCurrentWeather(String city) async {
    try {
      final response = await _dioClient.get(
        '$_baseUrl/weather',
        queryParameters: {
          'q': city,
          'appid': _apiKey,
          'units': 'metric',
        },
      );

      final data = response.data;
      if (data == null) {
        throw const ServerException(message: 'Empty response from server');
      }

      return WeatherModel.fromJson(data);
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
