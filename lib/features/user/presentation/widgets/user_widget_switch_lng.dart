import 'package:flutter/material.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_locale.dart';

class UserWidgetSwitchLng extends StatefulWidget {
  const UserWidgetSwitchLng({super.key, this.isRestart = true});
  final bool isRestart;

  @override
  State<UserWidgetSwitchLng> createState() => _UserWidgetSwitchLngState();
}

class _UserWidgetSwitchLngState extends State<UserWidgetSwitchLng> {
  String selectedLang = 'en';

  final Map<String, String> languages = {
    'en': 'English',
    'ar': 'العربية',
  };

  @override
  Widget build(BuildContext context) {
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    String langCode = localeController.locale.languageCode;
    if (langCode == 'en') {
      langCode = 'ar';
    } else {
      langCode = 'en';
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15), // fix: withOpacity
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: GestureDetector(
          onTap: () {
            // your action instead of opening the menu
            localeController.toggleLanguage();
          },
          child: AbsorbPointer(
            absorbing: true,
            child: DropdownButton<String>(
              value: langCode,
              dropdownColor: Colors.white,
              icon: Icon(Icons.language, color: AppColors.primary),
              borderRadius: BorderRadius.circular(12),

              // ✅ Build how the SELECTED value looks (neutral/default color)
              selectedItemBuilder: (context) {
                return languages.entries.map((entry) {
                  return Row(
                    children: [
                      Text(entry.key == 'en' ? "🇺🇸" : "🇸🇦",
                          style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Text(
                        entry.value,
                        // no color here → uses default (keeps selected text unchanged)
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  );
                }).toList();
              },

              // 👇 MENU items (opened list) — give them a custom color
              items: languages.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Row(
                    children: [
                      Text(entry.key == 'en' ? "🇺🇸" : "🇸🇦",
                          style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Text(
                        entry.value,
                        style:
                            const TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                );
              }).toList(),

              onChanged: (value) async {
                // your logic (unchanged)
                if (langCode != value) {
                  localeController.toggleLanguage();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
