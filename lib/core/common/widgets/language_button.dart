import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:Captain/core/theme/app_theme.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key, this.color = AppTheme.whiteColor});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.language, color: color),
      onPressed: () => showLanguageDialog(context),
    );
  }
}

Future<void> showLanguageDialog(BuildContext context) async {
  return showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      title: Text("Langues".tr()),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text("العربية".tr(), textAlign: TextAlign.center),
            trailing: const Text("🇸🇦"),
            onTap: () async {
              await dialogContext.setLocale(const Locale('ar'));
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
          ),
          ListTile(
            title: Text("Français".tr(), textAlign: TextAlign.center),
            trailing: const Text("🇫🇷"),
            onTap: () async {
              await dialogContext.setLocale(const Locale('fr'));
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
          ),
          ListTile(
            title: Text("Anglais".tr(), textAlign: TextAlign.center),
            trailing: const Text("🇺🇸"),
            onTap: () async {
              await dialogContext.setLocale(const Locale('en'));
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
          ),
        ],
      ),
    ),
  );
}


