import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/networking/client_provider.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/satark_tokens.dart';
import '../../widgets/satark_shield_mark.dart';
import '../history/history_screen.dart';
import '../radar/radar_screen.dart';
import '../system/system_status_screen.dart';
import '../triage/triage_screen.dart';

/// Responsive adaptive shell across mobile (bottom bar), tablet (rail),
/// and desktop (persistent sidebar + centered max-width canvas).
class SatarkShell extends ConsumerStatefulWidget {
  const SatarkShell({super.key});

  @override
  ConsumerState<SatarkShell> createState() => _SatarkShellState();
}

class _SatarkShellState extends ConsumerState<SatarkShell> {
  int _selectedIndex = 0;

  static const _destinations = [
    (
      'Triage',
      Icons.shield_outlined,
      Icons.shield_rounded,
    ),
    (
      'Radar',
      Icons.sensors_outlined,
      Icons.sensors_rounded,
    ),
    (
      'History',
      Icons.history_outlined,
      Icons.history_rounded,
    ),
    (
      'System',
      Icons.monitor_heart_outlined,
      Icons.monitor_heart_rounded,
    ),
  ];

  static const _screens = [
    TriageScreen(),
    RadarScreen(),
    HistoryScreen(),
    SystemStatusScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final screenSize = Breakpoints.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final body = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppConfig.maxContentWidth,
        ),
        child: AnimatedSwitcher(
          duration: SatarkTokens.medium,
          child: KeyedSubtree(
            key: ValueKey(_selectedIndex),
            child: _screens[_selectedIndex],
          ),
        ),
      ),
    );

    final themeToggle = IconButton(
      tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
      onPressed: () => ref.read(themeModeDarkProvider.notifier).toggle(isDark),
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
      ),
    );

    if (screenSize == ScreenSize.compact) {
      return Scaffold(
        appBar: AppBar(
          title: const _BrandLockup(),
          actions: [
            themeToggle,
            const SizedBox(width: SatarkTokens.s8),
          ],
        ),
        body: body,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (i) => setState(() => _selectedIndex = i),
          destinations: [
            for (final (label, icon, selectedIcon) in _destinations)
              NavigationDestination(
                icon: Icon(icon),
                selectedIcon: Icon(selectedIcon),
                label: label,
              ),
          ],
        ),
      );
    }

    final extended = screenSize == ScreenSize.expanded;
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: extended ? 228 : 80,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(
                right: BorderSide(color: Theme.of(context).dividerColor),
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: extended
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: extended
                          ? SatarkTokens.s20
                          : SatarkTokens.s12,
                      vertical: SatarkTokens.s20,
                    ),
                    child: extended
                        ? const _BrandLockup()
                        : const SatarkShieldMark(size: 28),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: SatarkTokens.s12,
                      ),
                      children: [
                        for (var i = 0; i < _destinations.length; i++)
                          _SidebarTile(
                            label: _destinations[i].$1,
                            icon: _selectedIndex == i
                                ? _destinations[i].$3
                                : _destinations[i].$2,
                            selected: _selectedIndex == i,
                            extended: extended,
                            onTap: () => setState(() => _selectedIndex = i),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(SatarkTokens.s12),
                    child: extended
                        ? Row(
                            children: [
                              themeToggle,
                              Text(
                                isDark ? 'Dark mode' : 'Light mode',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          )
                        : themeToggle,
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: SafeArea(child: body)),
        ],
      ),
    );
  }
}

class _BrandLockup extends StatelessWidget {
  const _BrandLockup();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SatarkShieldMark(size: 26),
        const SizedBox(width: SatarkTokens.s12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppConfig.appName, style: text.titleMedium),
            Text(AppConfig.appSubtitle, style: text.labelSmall),
          ],
        ),
      ],
    );
  }
}

class _SidebarTile extends StatelessWidget {
  const _SidebarTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.extended,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final bool extended;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = selected
        ? (isDark ? SatarkTokens.emeraldSoftDark : SatarkTokens.lightSurfaceAlt)
        : Colors.transparent;
    final fg = selected
        ? (isDark ? SatarkTokens.emerald : SatarkTokens.lightInk)
        : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65);

    return Padding(
      padding: const EdgeInsets.only(bottom: SatarkTokens.s4),
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(SatarkTokens.rMd),
        child: InkWell(
          borderRadius: BorderRadius.circular(SatarkTokens.rMd),
          onTap: onTap,
          child: SizedBox(
            height: 48,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: SatarkTokens.s12,
              ),
              child: Row(
                mainAxisAlignment: extended
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 20, color: fg),
                  if (extended) ...[
                    const SizedBox(width: SatarkTokens.s12),
                    Text(
                      label,
                      style: TextStyle(
                        color: fg,
                        fontSize: 14,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
