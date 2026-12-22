import 'package:material_ui/material_ui.dart';
import '../../core/constants/app_constants.dart';
import 'cosmic_ui.dart';

/// Destination metadata for top-level navigation.
class NavDestinationItem {
  const NavDestinationItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Adaptive navigation shell:
/// - `< 600 dp`: bottom [NavigationBar]
/// - `600..1024 dp`: compact [NavigationRail]
/// - `>= 1024 dp`: extended [NavigationRail]
class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.destinations,
    required this.body,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavDestinationItem> destinations;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width < AppConstants.compactBreakpoint) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          return Scaffold(
            body: body,
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF0B071A).withValues(alpha: 0.96)
                    : Theme.of(context).scaffoldBackgroundColor,
                border: Border(
                  top: BorderSide(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.10)
                        : Theme.of(context).colorScheme.outlineVariant,
                    width: 1,
                  ),
                ),
                boxShadow: isDark
                    ? [
                        BoxShadow(
                          color: kCosmicViolet.withValues(alpha: 0.16),
                          blurRadius: 20,
                          offset: const Offset(0, -4),
                        ),
                      ]
                    : null,
              ),
              child: NavigationBar(
                height: 70,
                backgroundColor: Colors.transparent,
                elevation: 0,
                indicatorColor: kCosmicViolet.withValues(alpha: 0.26),
                selectedIndex: currentIndex,
                onDestinationSelected: onDestinationSelected,
                destinations: [
                  for (var i = 0; i < destinations.length; i++)
                    NavigationDestination(
                      icon: Icon(
                        destinations[i].icon,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      selectedIcon: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            destinations[i].selectedIcon,
                            color: kCosmicGlow,
                          ),
                          const SizedBox(height: 2),
                          Container(
                            width: 24,
                            height: 2.5,
                            decoration: BoxDecoration(
                              color: kCosmicGlow,
                              borderRadius: BorderRadius.circular(2),
                              boxShadow: [
                                BoxShadow(
                                  color: kCosmicGlow.withValues(alpha: 0.7),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      label: destinations[i].label,
                    ),
                ],
              ),
            ),
          );
        }

        final isExpanded = width >= AppConstants.expandedBreakpoint;
        return Scaffold(
          body: Row(
            children: [
              NavigationRail(
                extended: isExpanded,
                selectedIndex: currentIndex,
                onDestinationSelected: onDestinationSelected,
                labelType: isExpanded
                    ? NavigationRailLabelType.none
                    : NavigationRailLabelType.all,
                destinations: [
                  for (final d in destinations)
                    NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ),
                ],
              ),
              const VerticalDivider(thickness: 1, width: 1),
              Expanded(child: body),
            ],
          ),
        );
      },
    );
  }
}
