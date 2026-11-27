import '../../domain/entities/weather.dart';

class WeatherModel extends Weather {
  const WeatherModel({
    required super.cityName,
    required super.temperature,
    required super.feelsLike,
    required super.description,
    required super.icon,
    required super.humidity,
    required super.windSpeed,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = (json['main'] as Map<String, dynamic>?) ?? {};
    final weatherList = (json['weather'] as List<dynamic>?) ?? [];
    final firstWeather = weatherList.isNotEmpty
        ? (weatherList.first as Map<String, dynamic>)
        : <String, dynamic>{};
    final wind = (json['wind'] as Map<String, dynamic>?) ?? {};

    return WeatherModel(
      cityName: (json['name'] as String?) ?? '',
      temperature: ((main['temp'] as num?) ?? 0).toDouble(),
      feelsLike: ((main['feels_like'] as num?) ?? 0).toDouble(),
      description: (firstWeather['description'] as String?) ?? '',
      icon: (firstWeather['icon'] as String?) ?? '',
      humidity: ((main['humidity'] as num?) ?? 0).toInt(),
      windSpeed: ((wind['speed'] as num?) ?? 0).toDouble(),
    );
  }
}
