import 'package:material_ui/material_ui.dart';
import '../../domain/entities/weather.dart';
import 'hourly_forecast_card.dart';
import 'weather_icon_widget.dart';

class WeatherLoadedView extends StatelessWidget {
  const WeatherLoadedView({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                // "Today" header
                const Text(
                  'Hari ini',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDateTime(DateTime.now()),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 32),
                // Temperature + Icon Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${weather.temperature.round()}°C',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 80,
                              fontWeight: FontWeight.bold,
                              height: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                    WeatherIconWidget(
                      iconCode: weather.icon,
                      size: 90,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // High / Low
                Text(
                  'Siang ${weather.tempMax.round()}°C, Malam ${weather.tempMin.round()}°C',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _capitalizeWords(weather.description),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),
                // Extra stats row
                Row(
                  children: [
                    _StatChip(
                      icon: Icons.water_drop_outlined,
                      label: '${weather.humidity}%',
                    ),
                    const SizedBox(width: 12),
                    _StatChip(
                      icon: Icons.air,
                      label: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                    ),
                    const SizedBox(width: 12),
                    _StatChip(
                      icon: Icons.thermostat_outlined,
                      label: 'Feels ${weather.feelsLike.round()}°C',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        // Hourly forecast card
        if (weather.hourlyForecast.isNotEmpty)
          HourlyForecastCard(hourly: weather.hourlyForecast),
      ],
    );
  }

  String _formatDateTime(DateTime dt) {
    const days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
      'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
    ];
    final day = days[dt.weekday - 1];
    final month = months[dt.month - 1];
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$day, ${dt.day} $month | $hour:$minute';
  }

  String _capitalizeWords(String text) {
    return text.split(' ').map((w) {
      if (w.isEmpty) return w;
      return w[0].toUpperCase() + w.substring(1);
    }).join(' ');
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
