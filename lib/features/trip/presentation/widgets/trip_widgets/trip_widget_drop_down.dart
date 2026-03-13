import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../generated/l10n.dart';

class TripWidgetDropDown extends StatelessWidget {
  const TripWidgetDropDown({
    super.key,
    required this.items,
    required this.onChanged,
    required this.hint,
    this.selectedItem,
    this.title,
    required this.imgPath,
  });

  final List<String> items;
  final Function(String? value) onChanged;
  final String hint;
  final String? selectedItem;
  final String? title;
  final String imgPath;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style:
                AppFontStyle(color: Colors.white, fontSize: 16).getFontStyle(),
          ),
          const SizedBox(height: 4),
        ],
        DropdownSearch<String>(
          items: items,
          selectedItem: selectedItem,
          // Show icon + hint when nothing is selected
          dropdownBuilder: (context, item) {
            final style = AppFontStyle(
              color: isLight ? Colors.black54 : Colors.white54,
            ).getFontStyle();

            if (item == null || item.isEmpty) {
              return Row(
                children: [
                  Image.asset(
                    imgPath,
                    color: Colors.black,
                    height: 25,
                    width: 25,
                  ),
                  const SizedBox(width: 5),
                  Text(hint, style: style),
                ],
              );
            }
            return Text(item, style: AppFontStyle().getFontStyle());
          },
          popupProps: PopupProps.menu(
            showSearchBox: true,
            searchFieldProps: TextFieldProps(
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: S.of(context).Search,
                hintStyle: TextStyle(color: AppColors.textColor),
                filled: true,
                fillColor: Colors.white.withValues(alpha: isLight ? 1 : 0.28),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColors.borderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColors.borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.black, width: 2),
                ),
              ),
            ),
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: AppFontStyle().getFontStyle(),
            dropdownSearchDecoration: InputDecoration(
              // no `hint:` here — it's not supported
              filled: true,
              fillColor: Colors.white.withValues(
                alpha: ThemeControllerProvider.of(
                  App.scaffoldMessengerKey.currentContext!,
                ).isLight
                    ? 1
                    : 0.28,
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.black, width: 2),
              ),
            ),
          ),
          dropdownButtonProps: const DropdownButtonProps(
            icon: Icon(Icons.keyboard_arrow_down, color: Colors.black),
          ),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
