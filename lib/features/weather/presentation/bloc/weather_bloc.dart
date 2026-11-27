import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_current_weather.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc({required this._getCurrentWeather})
      : super(const WeatherInitial()) {
    on<FetchCurrentWeatherEvent>(_onFetchCurrentWeather);
  }

  final GetCurrentWeather _getCurrentWeather;

  Future<void> _onFetchCurrentWeather(
    FetchCurrentWeatherEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(const WeatherLoading());
    final result = await _getCurrentWeather(event.city);
    result.fold(
      (failure) => emit(WeatherError(failure.message)),
      (weather) => emit(WeatherLoaded(weather)),
    );
  }
}
