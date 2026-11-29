import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection_container.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';
import '../bloc/weather_state.dart';
import '../widgets/weather_error_view.dart';
import '../widgets/weather_initial_view.dart';
import '../widgets/weather_loaded_view.dart';
import '../widgets/weather_loading_view.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<WeatherBloc>(),
      child: const _WeatherShell(),
    );
  }
}

class _WeatherShell extends StatefulWidget {
  const _WeatherShell();

  @override
  State<_WeatherShell> createState() => _WeatherShellState();
}

class _WeatherShellState extends State<_WeatherShell> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search() {
    final city = _controller.text.trim();
    if (city.isEmpty) return;
    context.read<WeatherBloc>().add(FetchCurrentWeatherEvent(city));
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherBloc, WeatherState>(
      builder: (context, state) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          backgroundColor: Colors.transparent,
          body: _WeatherGradientBackground(
            state: state,
            child: SafeArea(
              child: Column(
                children: [
                  _TopBar(controller: _controller, onSearch: _search),
                  Expanded(
                    child: _buildBody(state),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(WeatherState state) {
    if (state is WeatherLoading) {
      return const WeatherLoadingView();
    }
    if (state is WeatherError) {
      return WeatherErrorView(message: state.message, onRetry: _search);
    }
    if (state is WeatherLoaded) {
      return WeatherLoadedView(weather: state.weather);
    }
    return const WeatherInitialView();
  }
}

class _WeatherGradientBackground extends StatelessWidget {
  const _WeatherGradientBackground({
    required this.state,
    required this.child,
  });

  final WeatherState state;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: _gradientColors(state),
        ),
      ),
      child: child,
    );
  }

  List<Color> _gradientColors(WeatherState state) {
    if (state is WeatherLoaded) {
      final desc = state.weather.description.toLowerCase();
      if (desc.contains('rain') || desc.contains('drizzle')) {
        return [const Color(0xFF4A6FA5), const Color(0xFF8FB0D6)];
      }
      if (desc.contains('cloud')) {
        return [const Color(0xFF5B7FA6), const Color(0xFFA2BDD5)];
      }
      if (desc.contains('snow')) {
        return [const Color(0xFF8BAABF), const Color(0xFFD0E4F2)];
      }
      if (desc.contains('thunder')) {
        return [const Color(0xFF2D3A5C), const Color(0xFF5B6E99)];
      }
      // Clear / sunny
      return [const Color(0xFF2F7FC9), const Color(0xFF72B0E5)];
    }
    return [const Color(0xFF3B79C3), const Color(0xFF82B4E8)];
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.controller, required this.onSearch});

  final TextEditingController controller;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Location pill
          Expanded(
            child: GestureDetector(
              onTap: () => _showSearchSheet(context),
              child: BlocBuilder<WeatherBloc, WeatherState>(
                builder: (context, state) {
                  final city = state is WeatherLoaded
                      ? state.weather.cityName
                      : 'Search city...';
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Colors.red,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            city,
                            style: const TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSearchSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<WeatherBloc>(),
        child: _SearchSheet(controller: controller, onSearch: onSearch),
      ),
    );
  }
}

class _SearchSheet extends StatelessWidget {
  const _SearchSheet({required this.controller, required this.onSearch});

  final TextEditingController controller;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Search City',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) {
                onSearch();
                Navigator.pop(context);
              },
              decoration: InputDecoration(
                hintText: 'Enter city name...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  onSearch();
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF3B79C3),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Search'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
