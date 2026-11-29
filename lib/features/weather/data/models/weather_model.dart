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
    required super.tempMax,
    required super.tempMin,
    required super.hourlyForecast,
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
      tempMax: ((main['temp_max'] as num?) ?? 0).toDouble(),
      tempMin: ((main['temp_min'] as num?) ?? 0).toDouble(),
      hourlyForecast: const [],
    );
  }

  factory WeatherModel.fromCurrentAndForecast({
    required Map<String, dynamic> currentJson,
    required List<HourlyWeather> hourly,
  }) {
    final main = (currentJson['main'] as Map<String, dynamic>?) ?? {};
    final weatherList = (currentJson['weather'] as List<dynamic>?) ?? [];
    final firstWeather = weatherList.isNotEmpty
        ? (weatherList.first as Map<String, dynamic>)
        : <String, dynamic>{};
    final wind = (currentJson['wind'] as Map<String, dynamic>?) ?? {};

    return WeatherModel(
      cityName: (currentJson['name'] as String?) ?? '',
      temperature: ((main['temp'] as num?) ?? 0).toDouble(),
      feelsLike: ((main['feels_like'] as num?) ?? 0).toDouble(),
      description: (firstWeather['description'] as String?) ?? '',
      icon: (firstWeather['icon'] as String?) ?? '',
      humidity: ((main['humidity'] as num?) ?? 0).toInt(),
      windSpeed: ((wind['speed'] as num?) ?? 0).toDouble(),
      tempMax: ((main['temp_max'] as num?) ?? 0).toDouble(),
      tempMin: ((main['temp_min'] as num?) ?? 0).toDouble(),
      hourlyForecast: hourly,
    );
  }
}

class HourlyWeatherModel extends HourlyWeather {
  const HourlyWeatherModel({
    required super.time,
    required super.temperature,
    required super.icon,
    required super.precipitationProbability,
  });

  factory HourlyWeatherModel.fromJson(Map<String, dynamic> json) {
    final dt = (json['dt'] as num?)?.toInt() ?? 0;
    final time = DateTime.fromMillisecondsSinceEpoch(dt * 1000);
    final main = (json['main'] as Map<String, dynamic>?) ?? {};
    final weatherList = (json['weather'] as List<dynamic>?) ?? [];
    final firstWeather = weatherList.isNotEmpty
        ? (weatherList.first as Map<String, dynamic>)
        : <String, dynamic>{};
    final pop = ((json['pop'] as num?) ?? 0).toDouble();

    return HourlyWeatherModel(
      time: time,
      temperature: ((main['temp'] as num?) ?? 0).toDouble(),
      icon: (firstWeather['icon'] as String?) ?? '',
      precipitationProbability: (pop * 100).round(),
    );
  }
}
