import 'package:material_ui/material_ui.dart';
import 'core/di/injection_container.dart' as di;
import 'core/theme/app_theme.dart';
import 'features/weather/presentation/pages/weather_page.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const apiKey = String.fromEnvironment(
    'OPENWEATHER_API_KEY',
    // defaultValue: '5014f9c2f6384b62e3f6416742faf257',
  );
  await di.init(
    baseUrl: 'https://api.openweathermap.org/data/2.5',
    apiKey: apiKey,
  );
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const WeatherPage(),
    );
  }
}
