# Weather UI

A clean, modern weather app interface built with Flutter. It has a purple-blue gradient and translucent "glass" cards.

<!-- Add a screenshot here: run the app, take a screenshot, save it as
     screenshots/home.png and uncomment the line below. -->
<!-- ![Home screen](screenshots/home.png) -->

## Features

- Current weather: city, large temperature, condition, and daily max/min
- Hourly forecast row
- 7-day forecast with highs and lows, with today highlighted
- Tappable air-quality card that opens a details sheet
- Detail cards for sunrise, sunset, UV index, feels like, humidity and wind
- Scrollable layout that works on small screens, in landscape and with large text
- Poppins font through [`google_fonts`](https://pub.dev/packages/google_fonts)

The app currently shows **sample data** (`WeatherData.sample` in `lib/models/weather.dart`). Because every widget reads from the `WeatherData` model, you can connect a real API (for example [Open-Meteo](https://open-meteo.com/), which needs no API key) by building a `WeatherData` from the response.

## Project structure

```
lib/
├── main.dart                  # App entry point and theme
├── models/weather.dart        # Data models and sample data
├── screens/home_screen.dart   # Main screen layout
├── theme/app_colors.dart      # Colors and gradients
└── widgets/
    ├── air_quality_card.dart
    ├── current_weather.dart
    ├── forecast_card.dart
    ├── glass_card.dart
    └── info_card.dart
test/widget_test.dart          # Widget tests for the home screen
```

## Getting started

Requires the [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart 3.8 or newer).

```bash
git clone https://github.com/turanraftamim/mobileappweatherui.git
cd mobileappweatherui
flutter pub get
flutter run
```

Run the analyzer and the tests:

```bash
flutter analyze
flutter test
```
