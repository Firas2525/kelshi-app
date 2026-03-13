import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';

class FAQTile extends StatefulWidget {
  final String question;
  final String answer;

  const FAQTile({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  State<FAQTile> createState() => _FAQTileState();
}

class _FAQTileState extends State<FAQTile> with TickerProviderStateMixin {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isLight ? Colors.grey.withValues(alpha: 0.29) : Colors.white12,
          border: Border.all(color: isLight ? Colors.grey : Colors.white30),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.question,
                    style: AppFontStyle(
                      fontSize: 14,
                    ).getFontStyle(),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: ConstrainedBox(
                      constraints: _isExpanded
                          ? const BoxConstraints()
                          : const BoxConstraints(maxHeight: 0),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: Text(
                          widget.answer,
                          style: AppFontStyle(
                            color: ThemeControllerProvider.of(App
                                        .scaffoldMessengerKey.currentContext!)
                                    .isLight
                                ? Colors.black38
                                : Colors.white38,
                            fontSize: 12.4,
                          ).getFontStyle(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Animated arrow
            AnimatedRotation(
              duration: const Duration(milliseconds: 300),
              turns: _isExpanded ? 0.5 : 0,
              child: Icon(
                Icons.keyboard_arrow_down_outlined,
                color: ThemeControllerProvider.of(
                            App.scaffoldMessengerKey.currentContext!)
                        .isLight
                    ? Colors.black
                    : Colors.white,
                size: 35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
