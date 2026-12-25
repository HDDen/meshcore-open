import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mco_service/mco_service.dart';

import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import '../theme/theme_icons.dart';
import 'themed_icon.dart';
import 'popup_menu_row.dart';

class QuickSwitchBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final int contactsUnreadCount;
  final int channelsUnreadCount;
  final bool highContrast;

  const QuickSwitchBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.contactsUnreadCount = 0,
    this.channelsUnreadCount = 0,
    this.highContrast = false,
  });

  static void _open(BuildContext context, McoE0 entry, ValueChanged<int> onSelected) {
    entry.open(context, (routeContext) => SafeArea(top: false, child: QuickSwitchBar(
      selectedIndex: -1, onDestinationSelected: (index) {
        Navigator.of(routeContext).pop(); onSelected(index);
      })));
  }

  static List<PopupMenuEntry<dynamic>> mcoE2(BuildContext context, ValueChanged<int> onSelected) {
    final entry = mcoE1(context);
    if (entry == null) { return const []; }
    return [PopupMenuItem(child: PopupMenuRow(icon: entry.icon, text: entry.label),
      onTap: () => _open(context, entry, onSelected))];
  }

  @override
  Widget build(BuildContext context) {
    final entry = mcoE1(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final brightness = theme.brightness;
    final labelStyle = theme.textTheme.labelMedium ?? const TextStyle();
    final background = highContrast
        ? MapPalette.panelOn(brightness)
        : Colors.transparent;
    // The selected icon sits on the primary indicator pill (needs onPrimary),
    // but the label sits on the transparent nav background (needs onSurface,
    // otherwise it is white/invisible in light theme).
    final selectedIconColor = highContrast
        ? MapPalette.textPrimaryOn(brightness)
        : colorScheme.onPrimary;
    final selectedLabelColor = highContrast
        ? MapPalette.textPrimaryOn(brightness)
        : colorScheme.onSurface;
    final unselectedColor = highContrast
        ? MapPalette.textSecondaryOn(brightness)
        : colorScheme.onSurfaceVariant;
    final indicator = highContrast ? MapPalette.selected : colorScheme.primary;

    return SizedBox(
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: background,
              border: Border.all(
                color: highContrast
                    ? MapPalette.borderOn(brightness)
                    : colorScheme.outlineVariant.withValues(alpha: 0.4),
              ),
            ),
            child: NavigationBarTheme(
              data: NavigationBarThemeData(
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                shadowColor: Colors.transparent,
                indicatorColor: indicator,
                labelTextStyle: WidgetStateProperty.resolveWith((states) {
                  final isSelected = states.contains(WidgetState.selected);
                  return labelStyle.copyWith(
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? selectedLabelColor : unselectedColor,
                  );
                }),
                iconTheme: WidgetStateProperty.resolveWith((states) {
                  final isSelected = states.contains(WidgetState.selected);
                  return IconThemeData(
                    color: isSelected ? selectedIconColor : unselectedColor,
                  );
                }),
              ),
              child: NavigationBar(
                height: 60,
                selectedIndex: entry == null ? (selectedIndex < 0 ? 0 : selectedIndex) : (selectedIndex < 0 ? 2 : selectedIndex == 2 ? 3 : selectedIndex),
                onDestinationSelected: (index) {
                  FocusManager.instance.primaryFocus?.unfocus();
                  if (entry != null && index == 2) {
                    if (selectedIndex >= 0) { _open(context, entry, onDestinationSelected); }
                  } else {
                    onDestinationSelected(entry != null && index > 2 ? index - 1 : index);
                  }
                },
                destinations: [
                  NavigationDestination(
                    icon: _buildIconWithBadge(
                      const ThemedIcon(ThemeIconSlot.contacts),
                      contactsUnreadCount,
                    ),
                    selectedIcon: _buildIconWithBadge(
                      const ThemedIcon(ThemeIconSlot.contacts, selected: true),
                      contactsUnreadCount,
                    ),
                    label: context.l10n.nav_contacts,
                  ),
                  NavigationDestination(
                    icon: _buildIconWithBadge(
                      const ThemedIcon(ThemeIconSlot.channels),
                      channelsUnreadCount,
                    ),
                    selectedIcon: _buildIconWithBadge(
                      const ThemedIcon(ThemeIconSlot.channels),
                      channelsUnreadCount,
                    ),
                    label: context.l10n.nav_channels,
                  ),
                  if (entry != null) NavigationDestination(icon: Icon(entry.icon), label: entry.label),
                  NavigationDestination(
                    icon: const ThemedIcon(ThemeIconSlot.map),
                    selectedIcon: const ThemedIcon(ThemeIconSlot.map, selected: true),
                    label: context.l10n.nav_map,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIconWithBadge(Widget icon, int count) {
    if (count <= 0) return icon;
    final label = count > 99 ? '99+' : '$count';
    return Badge(label: Text(label), child: icon);
  }
}
