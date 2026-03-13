import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';

class TripWidgetTxtField extends StatefulWidget {
  const TripWidgetTxtField({
    super.key,
    required this.hintTxt,
    this.isPassword = false,
    this.height,
    this.maxLines = 1,
    this.textInputType,
    this.controller,
    this.isDigitsOnly = false,
    this.isDicimal = false,
    this.maxLength,
    this.style,
    this.onChanged,
    this.focusNode,
    this.title,
    this.enabled = true,
    required this.imgPath,
  });

  final bool enabled;
  final String hintTxt;
  final String imgPath;
  final String? title;
  final bool isPassword;
  final double? height;
  final int? maxLines;
  final TextInputType? textInputType;
  final TextEditingController? controller;
  final bool isDigitsOnly;
  final bool isDicimal; // keeping your original name
  final int? maxLength;
  final TextStyle? style;
  final FocusNode? focusNode;
  final Function(String value)? onChanged;

  @override
  State<TripWidgetTxtField> createState() => _TripWidgetTxtFieldState();
}

class _TripWidgetTxtFieldState extends State<TripWidgetTxtField> {
  bool isVisible = false;

  @override
  void initState() {
    super.initState();
    if (widget.isPassword) isVisible = true;
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) ...[
          Text(widget.title!, style: AppFontStyle(fontSize: 16).getFontStyle()),
          const SizedBox(height: 4),
        ],
        Container(
          height: widget.height,
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white.withValues(alpha: isLight ? 1 : 0.28),
            border: Border.all(color: Colors.white54),
          ),
          child: TextField(
            enabled: widget.enabled,
            controller: widget.controller,
            obscureText: isVisible,
            maxLength: widget.maxLength,
            enableSuggestions: !widget.isPassword,
            autocorrect: !widget.isPassword,
            cursorColor: isLight ? Colors.black : Colors.white,
            maxLines: widget.isPassword ? 1 : (widget.maxLines ?? 1),
            onChanged: widget.onChanged,
            focusNode: widget.focusNode,
            keyboardType: widget.isDigitsOnly
                ? TextInputType.number
                : widget.isDicimal
                    ? const TextInputType.numberWithOptions(decimal: true)
                    : widget.textInputType,
            inputFormatters: widget.isDigitsOnly
                ? [FilteringTextInputFormatter.digitsOnly]
                : null,
            decoration: InputDecoration(
              // ✅ Use hintText + prefixIcon instead of `hint: Widget`
              hintText: widget.hintTxt,
              hintStyle: AppFontStyle(
                color: isLight ? Colors.black54 : Colors.white54,
              ).getFontStyle(),
              prefixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Image.asset(
                  widget.imgPath,
                  color: Colors.black,
                  height: 25,
                  width: 25,
                ),
              ),
              prefixIconConstraints:
                  const BoxConstraints(minWidth: 0, minHeight: 0),
              counterText: '',
              isDense: true,
              border: InputBorder.none,
              suffixIcon: widget.isPassword
                  ? InkWell(
                      onTap: () => setState(() => isVisible = !isVisible),
                      child: Icon(
                        isVisible ? Icons.visibility : Icons.visibility_off,
                        color: (isLight ? Colors.black : Colors.white)
                            .withValues(alpha: 0.8),
                      ),
                    )
                  : null,
            ),
            style: widget.style ?? AppFontStyle().getFontStyle(),
          ),
        ),
      ],
    );
  }
}
