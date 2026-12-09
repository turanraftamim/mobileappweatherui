import 'package:flutter/material.dart';

import '../models/weather.dart';

/// The large "hero" block at the top: city, current temperature and condition.
class CurrentWeather extends StatelessWidget {
  const CurrentWeather({super.key, required this.weather});

  final WeatherData weather;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label:
          '${weather.city}, ${weather.currentTemp} degrees, ${weather.condition}',
      child: ExcludeSemantics(
        child: Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on, color: Colors.white, size: 20),
                const SizedBox(width: 4),
                Text(
                  weather.city,
                  style: textTheme.titleLarge?.copyWith(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Icon(weather.conditionIcon, color: Colors.white, size: 96),
            Text(
              '${weather.currentTemp}°',
              style: textTheme.displayLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 72,
              ),
            ),
            Text(
              weather.condition,
              style: textTheme.titleMedium?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 4),
            Text(
              'Max: ${weather.maxTemp}°   Min: ${weather.minTemp}°',
              style: textTheme.bodyLarge?.copyWith(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
