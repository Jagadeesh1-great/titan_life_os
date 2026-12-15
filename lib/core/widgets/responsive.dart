import 'package:flutter/material.dart';

/// Width breakpoints (logical pixels) used across the app.
abstract final class Breakpoints {
  /// At or above this width the app uses a side navigation rail and grids.
  static const double expanded = 840;

  /// Width at which the navigation rail also shows text labels beside icons.
  static const double extendedRail = 1200;
}

bool isExpandedWidth(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= Breakpoints.expanded;

/// Centers [child] and stops it stretching across very wide desktop windows.
class MaxWidth extends StatelessWidget {
  const MaxWidth({super.key, required this.child, this.maxWidth = 1100});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
