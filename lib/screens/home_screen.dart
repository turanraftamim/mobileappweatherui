import 'package:flutter/material.dart';

import '../models/weather.dart';
import '../theme/app_colors.dart';
import '../widgets/air_quality_card.dart';
import '../widgets/current_weather.dart';
import '../widgets/forecast_card.dart';
import '../widgets/info_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.weather});

  final WeatherData weather;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.background),
        child: SafeArea(
          // Scrollable so nothing overflows on small screens, in landscape
          // or with a large system font size.
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 8),
              CurrentWeather(weather: weather),
              const SizedBox(height: 28),
              const _SectionTitle('Today'),
              _HorizontalList(
                children: [
                  for (final (i, hour) in weather.hourly.indexed)
                    ForecastCard(
                      label: hour.time,
                      temperature: '${hour.temp}°',
                      icon: hour.icon,
                      highlighted: i == 0,
                    ),
                ],
              ),
              const SizedBox(height: 24),
              const _SectionTitle('7-Day Forecast'),
              _HorizontalList(
                children: [
                  for (final (i, day) in weather.daily.indexed)
                    ForecastCard(
                      label: day.day,
                      temperature: '${day.maxTemp}°',
                      secondaryTemperature: '${day.minTemp}°',
                      icon: day.icon,
                      highlighted: i == 0,
                    ),
                ],
              ),
              const SizedBox(height: 24),
              AirQualityCard(
                index: weather.airQualityIndex,
                label: weather.airQualityLabel,
              ),
              const SizedBox(height: 16),
              _InfoGrid(
                children: [
                  InfoCard(
                    title: 'Sunrise',
                    value: weather.sunrise,
                    icon: Icons.wb_twilight,
                  ),
                  InfoCard(
                    title: 'Sunset',
                    value: weather.sunset,
                    icon: Icons.nights_stay,
                  ),
                  InfoCard(
                    title: 'UV Index',
                    value: '${weather.uvIndex}',
                    subtitle: weather.uvLabel,
                    icon: Icons.wb_sunny,
                  ),
                  InfoCard(
                    title: 'Feels Like',
                    value: '${weather.feelsLike}°',
                    icon: Icons.thermostat,
                  ),
                  InfoCard(
                    title: 'Humidity',
                    value: '${weather.humidity}%',
                    icon: Icons.water_drop,
                  ),
                  InfoCard(
                    title: 'Wind',
                    value: '${weather.windSpeedKmh} km/h',
                    subtitle: weather.windDirection,
                    icon: Icons.air,
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// Horizontally scrolling row of cards that sizes itself to its content.
class _HorizontalList extends StatelessWidget {
  const _HorizontalList({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final (i, child) in children.indexed) ...[
            if (i > 0) const SizedBox(width: 10),
            child,
          ],
        ],
      ),
    );
  }
}

/// Two-column grid whose rows grow to fit their content (no fixed heights).
class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += 2) {
      if (rows.isNotEmpty) rows.add(const SizedBox(height: 12));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: children[i]),
              const SizedBox(width: 12),
              Expanded(
                child: i + 1 < children.length
                    ? children[i + 1]
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}
