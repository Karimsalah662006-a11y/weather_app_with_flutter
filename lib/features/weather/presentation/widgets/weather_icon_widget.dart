import 'package:material_ui/material_ui.dart';

/// Displays a weather icon from OpenWeatherMap CDN.
/// Falls back to a Material icon on error or when [iconCode] is empty.
class WeatherIconWidget extends StatelessWidget {
  const WeatherIconWidget({
    super.key,
    required this.iconCode,
    this.size = 48,
  });

  final String iconCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (iconCode.isEmpty) {
      return Icon(Icons.wb_sunny_outlined, size: size, color: Colors.white70);
    }

    return Image.network(
      'https://openweathermap.org/img/wn/$iconCode@2x.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) =>
          Icon(Icons.wb_sunny_outlined, size: size, color: Colors.white70),
    );
  }
}
