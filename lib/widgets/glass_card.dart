import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Translucent rounded container used by most cards on the home screen.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 16,
    this.alpha = 0.12,
    this.highlighted = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double alpha;

  /// Draws the card with the accent gradient instead of the glass fill.
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: highlighted ? null : AppColors.glass(alpha),
        gradient: highlighted ? AppColors.highlight : null,
        border: Border.all(color: Colors.white24),
      ),
      child: child,
    );
  }
}
