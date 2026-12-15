import 'package:flutter/material.dart';

import '../core/widgets/responsive.dart';

/// One top-level screen of the app (shown as a tab or a rail item).
class AppDestination {
  const AppDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.builder,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;

  /// Builds the page. [goTo] lets a page jump to another destination.
  final Widget Function(BuildContext context, ValueChanged<int> goTo) builder;
}

/// Adaptive navigation: a bottom bar on phones, a side rail on tablets,
/// desktop and wide browser windows.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.destinations});

  final List<AppDestination> destinations;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  void _goTo(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pages = IndexedStack(
      index: _index,
      children: [for (final d in widget.destinations) d.builder(context, _goTo)],
    );

    if (width >= Breakpoints.expanded) {
      final extended = width >= Breakpoints.extendedRail;
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _index,
              onDestinationSelected: _goTo,
              extended: extended,
              labelType: extended ? null : NavigationRailLabelType.all,
              destinations: [
                for (final d in widget.destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: pages),
          ],
        ),
      );
    }

    return Scaffold(
      body: pages,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goTo,
        destinations: [
          for (final d in widget.destinations)
            NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: d.label,
            ),
        ],
      ),
    );
  }
}
