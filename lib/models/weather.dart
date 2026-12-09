import 'package:flutter/material.dart';

/// Forecast for a single day in the 7-day list.
class DayForecast {
  const DayForecast({
    required this.day,
    required this.maxTemp,
    required this.minTemp,
    required this.icon,
  });

  final String day;
  final int maxTemp;
  final int minTemp;
  final IconData icon;
}

/// Forecast for a single hour in the hourly list.
class HourlyForecast {
  const HourlyForecast({
    required this.time,
    required this.temp,
    required this.icon,
  });

  final String time;
  final int temp;
  final IconData icon;
}

/// Everything the home screen needs to render.
///
/// The UI only reads from this class, so the [sample] data can later be
/// replaced with data from a real weather API without touching any widgets.
class WeatherData {
  const WeatherData({
    required this.city,
    required this.currentTemp,
    required this.condition,
    required this.conditionIcon,
    required this.maxTemp,
    required this.minTemp,
    required this.feelsLike,
    required this.hourly,
    required this.daily,
    required this.airQualityIndex,
    required this.airQualityLabel,
    required this.sunrise,
    required this.sunset,
    required this.uvIndex,
    required this.uvLabel,
    required this.humidity,
    required this.windSpeedKmh,
    required this.windDirection,
  });

  final String city;
  final int currentTemp;
  final String condition;
  final IconData conditionIcon;
  final int maxTemp;
  final int minTemp;
  final int feelsLike;
  final List<HourlyForecast> hourly;
  final List<DayForecast> daily;
  final int airQualityIndex;
  final String airQualityLabel;
  final String sunrise;
  final String sunset;
  final int uvIndex;
  final String uvLabel;
  final int humidity;
  final int windSpeedKmh;
  final String windDirection;

  /// Sample data used until a real weather API is connected.
  static const WeatherData sample = WeatherData(
    city: 'Dhaka',
    currentTemp: 24,
    condition: 'Mostly Cloudy',
    conditionIcon: Icons.cloud,
    maxTemp: 27,
    minTemp: 16,
    feelsLike: 25,
    hourly: [
      HourlyForecast(time: 'Now', temp: 24, icon: Icons.cloud),
      HourlyForecast(time: '4 PM', temp: 24, icon: Icons.wb_cloudy),
      HourlyForecast(time: '5 PM', temp: 23, icon: Icons.wb_twilight),
      HourlyForecast(time: '6 PM', temp: 21, icon: Icons.nights_stay),
      HourlyForecast(time: '7 PM', temp: 20, icon: Icons.nights_stay),
      HourlyForecast(time: '8 PM', temp: 19, icon: Icons.bedtime),
      HourlyForecast(time: '9 PM', temp: 18, icon: Icons.bedtime),
    ],
    daily: [
      DayForecast(day: 'Today', maxTemp: 27, minTemp: 16, icon: Icons.cloud),
      DayForecast(day: 'Thu', maxTemp: 26, minTemp: 16, icon: Icons.wb_sunny),
      DayForecast(day: 'Fri', maxTemp: 26, minTemp: 15, icon: Icons.wb_sunny),
      DayForecast(day: 'Sat', maxTemp: 25, minTemp: 15, icon: Icons.cloud_queue),
      DayForecast(day: 'Sun', maxTemp: 24, minTemp: 14, icon: Icons.cloud),
      DayForecast(day: 'Mon', maxTemp: 25, minTemp: 15, icon: Icons.wb_sunny),
      DayForecast(day: 'Tue', maxTemp: 26, minTemp: 16, icon: Icons.wb_sunny),
    ],
    airQualityIndex: 3,
    airQualityLabel: 'Low Health Risk',
    sunrise: '6:32 AM',
    sunset: '5:12 PM',
    uvIndex: 4,
    uvLabel: 'Moderate',
    humidity: 62,
    windSpeedKmh: 9,
    windDirection: 'NW',
  );
}
