import 'package:flutter/material.dart';

import 'glass_card.dart';

/// Small vertical card used in both the hourly row and the 7-day row.
class ForecastCard extends StatelessWidget {
  const ForecastCard({
    super.key,
    required this.label,
    required this.temperature,
    required this.icon,
    this.secondaryTemperature,
    this.highlighted = false,
  });

  /// Day name ("Mon") or time ("4 PM").
  final String label;

  /// Main temperature text, e.g. "24°".
  final String temperature;

  /// Optional smaller text under the main temperature, e.g. the daily low.
  final String? secondaryTemperature;

  final IconData icon;

  /// Highlights the card (used for "Today" / "Now").
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final secondary = secondaryTemperature;

    return Semantics(
      label: '$label, $temperature'
          '${secondary != null ? ', low $secondary' : ''}',
      child: ExcludeSemantics(
        child: GlassCard(
          highlighted: highlighted,
          alpha: 0.2,
          borderRadius: 20,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: SizedBox(
            width: 56,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Icon(icon, color: Colors.white, size: 26),
                const SizedBox(height: 8),
                Text(
                  temperature,
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
                if (secondary != null)
                  Text(
                    secondary,
                    style: textTheme.bodySmall?.copyWith(color: Colors.white70),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
