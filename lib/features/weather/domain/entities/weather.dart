import 'package:equatable/equatable.dart';

class HourlyWeather extends Equatable {
  final DateTime time;
  final double temperature;
  final String icon;
  final int precipitationProbability;

  const HourlyWeather({
    required this.time,
    required this.temperature,
    required this.icon,
    required this.precipitationProbability,
  });

  @override
  List<Object?> get props => [time, temperature, icon, precipitationProbability];
}

class Weather extends Equatable {
  final String cityName;
  final double temperature;
  final double feelsLike;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;
  final double tempMax;
  final double tempMin;
  final List<HourlyWeather> hourlyForecast;

  const Weather({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    required this.tempMax,
    required this.tempMin,
    required this.hourlyForecast,
  });

  @override
  List<Object?> get props => [
    cityName,
    temperature,
    feelsLike,
    description,
    icon,
    humidity,
    windSpeed,
    tempMax,
    tempMin,
    hourlyForecast,
  ];
}
