import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:super_app/features/trip/presentation/widgets/trip_widgets/trip_widget_txt_field.dart';
import '../../../../../../generated/l10n.dart';
import '../../../../../../core/utils/assets_manager.dart';
import '../../../../../../configs/app_colors.dart';

class TripDatePickerField extends StatefulWidget {
  const TripDatePickerField({super.key, required this.controller});
  final TextEditingController controller;
  @override
  State<TripDatePickerField> createState() => _TripDatePickerFieldState();
}

class _TripDatePickerFieldState extends State<TripDatePickerField> {
  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: today,
      //TODO change to today
      firstDate: today,
      lastDate: DateTime(2100),
      builder: (context, child) {
        final isLight = ThemeControllerProvider.of(context).isLight;
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: Colors.black,
              surface: Colors.white,
            ),
            dialogBackgroundColor: isLight ? Colors.white : Colors.black,
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final formatted = DateFormat('yyyy-MM-dd', 'en').format(picked);
      setState(() {
        widget.controller.text = formatted;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickDate(context),
      child: AbsorbPointer(
        child: TripWidgetTxtField(
          hintTxt: S.of(context).selectDate,
          imgPath: ImgAsset.calendarIcon,
          controller: widget.controller,
        ),
      ),
    );
  }
}
