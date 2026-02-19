import 'package:flutter/material.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:provider/provider.dart';
import 'package:Captain/core/theme/theme_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:Captain/core/common/widgets/language_button.dart';

class DrawerScreen extends StatelessWidget {
  final int selectedIndex;
  final void Function(int index) onTapItem;

  const DrawerScreen({
    super.key,
    required this.selectedIndex,
    required this.onTapItem,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final theme = Theme.of(context);

    const selectedBg = Color(0x33FFC107);

    final items = [
      {'title': AppString.drawerHome, 'icon': Icons.home},
      {'title': AppString.drawerProfile, 'icon': Icons.person},
      {'title': AppString.drawerOrders, 'icon': Icons.history},
      {'title': AppString.drawerContact, 'icon': Icons.contact_phone},
      {'title': AppString.logout, 'icon': Icons.logout},
      {'title': AppString.deleteAccount, 'icon': Icons.delete},
    ];

    return Drawer(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            SwitchListTile(
              value: themeProvider.isDark,
              onChanged: (_) => themeProvider.toggleTheme(),
              title: Text(
                AppString.darkMode,
                style: TextStyle(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              secondary: Icon(
                Icons.dark_mode,
                color: theme.colorScheme.primary,
              ),
            ),

            // ✅ Section langue (même widget que Login)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  Icon(Icons.language, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Langue".tr(), // ou AppString.language si tu l’as
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const LanguageButton(),
                ],
              ),
            ),

            const Divider(),

            ...List.generate(items.length, (i) {
              final bool selected = i == selectedIndex;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Material(
                  color: selected ? selectedBg : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => onTapItem(i),
                    child: Container(
                      height: 55,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Icon(
                            items[i]['icon'] as IconData,
                            color: theme.colorScheme.primary,
                            size: 26,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              items[i]['title'] as String,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: theme.colorScheme.primary,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
