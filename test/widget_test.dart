import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:weather_ui/models/weather.dart';
import 'package:weather_ui/screens/home_screen.dart';

// HomeScreen is pumped directly (instead of WeatherApp) so the tests don't try
// to download Google Fonts over the network.
Widget buildHome() => const MaterialApp(
      home: HomeScreen(weather: WeatherData.sample),
    );

Finder get mainScrollable => find.byType(Scrollable).first;

void main() {
  testWidgets('shows the city, current temperature and condition',
      (tester) async {
    await tester.pumpWidget(buildHome());

    expect(find.text('Dhaka'), findsOneWidget);
    expect(find.text('24°'), findsWidgets);
    expect(find.text('Mostly Cloudy'), findsOneWidget);
    expect(find.text('Max: 27°   Min: 16°'), findsOneWidget);
  });

  testWidgets('7-day forecast shows seven days', (tester) async {
    await tester.pumpWidget(buildHome());

    await tester.scrollUntilVisible(
      find.text('7-Day Forecast'),
      200,
      scrollable: mainScrollable,
    );
    expect(find.text('7-Day Forecast'), findsOneWidget);
    expect(WeatherData.sample.daily, hasLength(7));
    for (final day in ['Thu', 'Fri', 'Sat', 'Sun', 'Mon', 'Tue']) {
      expect(find.text(day), findsOneWidget);
    }
  });

  testWidgets('tapping the air quality card opens the details sheet',
      (tester) async {
    await tester.pumpWidget(buildHome());

    await tester.scrollUntilVisible(
      find.text('AIR QUALITY'),
      200,
      scrollable: mainScrollable,
    );
    await tester.tap(find.text('AIR QUALITY'));
    await tester.pumpAndSettle();

    expect(find.text('Air Quality: 3 – Low Health Risk'), findsOneWidget);
  });

  testWidgets('detail cards are shown', (tester) async {
    await tester.pumpWidget(buildHome());

    for (final title in ['SUNRISE', 'SUNSET', 'UV INDEX', 'WIND']) {
      await tester.scrollUntilVisible(
        find.text(title),
        200,
        scrollable: mainScrollable,
      );
      expect(find.text(title), findsOneWidget);
    }
  });
}
