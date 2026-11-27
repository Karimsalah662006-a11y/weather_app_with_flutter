import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/utils/responsive.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';
import '../bloc/weather_state.dart';
import '../widgets/weather_details_card.dart';
import '../widgets/weather_search_bar.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController _cityController = TextEditingController();

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  void _onSearch(BuildContext context) {
    final city = _cityController.text.trim();
    if (city.isEmpty) return;
    context.read<WeatherBloc>().add(FetchCurrentWeatherEvent(city));
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<WeatherBloc>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Weather'),
              centerTitle: true,
            ),
            body: SafeArea(
              child: ResponsiveLayout(
                mobile: (context) => _WeatherContent(
                  controller: _cityController,
                  onSearch: () => _onSearch(context),
                  maxWidth: Responsive.mobileBreakpoint,
                  horizontalPadding: 16,
                ),
                tablet: (context) => _WeatherContent(
                  controller: _cityController,
                  onSearch: () => _onSearch(context),
                  maxWidth: 640,
                  horizontalPadding: 24,
                ),
                desktop: (context) => _WeatherContent(
                  controller: _cityController,
                  onSearch: () => _onSearch(context),
                  maxWidth: 820,
                  horizontalPadding: 32,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  const _WeatherContent({
    required this.controller,
    required this.onSearch,
    required this.maxWidth,
    required this.horizontalPadding,
  });

  final TextEditingController controller;
  final VoidCallback onSearch;
  final double maxWidth;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 16,
          ),
          child: Column(
            children: [
              WeatherSearchBar(
                controller: controller,
                onSearch: onSearch,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: BlocBuilder<WeatherBloc, WeatherState>(
                  builder: (context, state) {
                    if (state is WeatherLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (state is WeatherError) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 44,
                              color: colorScheme.error,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              state.message,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 16),
                            OutlinedButton(
                              onPressed: onSearch,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }
                    if (state is WeatherLoaded) {
                      return SingleChildScrollView(
                        child: WeatherDetailsCard(weather: state.weather),
                      );
                    }
                    return Center(
                      child: Text(
                        'Search for a city to view weather',
                        style: textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
