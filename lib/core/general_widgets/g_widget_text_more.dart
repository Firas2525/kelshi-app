import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';

import '../../configs/app_colors.dart';

class GWidgetTextMore extends StatefulWidget {
  final String text;
  final int trimLines;
  final AppFontStyle? appFontStyle;

  const GWidgetTextMore({
    super.key,
    required this.text,
    this.appFontStyle,
    this.trimLines = 2,
  });

  @override
  State<GWidgetTextMore> createState() => _GWidgetTextMoreState();
}

class _GWidgetTextMoreState extends State<GWidgetTextMore> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, size) {
        // When collapsed
        final span = TextSpan(
          text: widget.text,
          style: DefaultTextStyle.of(context).style,
        );

        final tp = TextPainter(
          text: span,
          maxLines: widget.trimLines,
          textDirection: TextDirection.ltr,
        );
        tp.layout(maxWidth: size.maxWidth);

        final isOverflow = tp.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.text,
                maxLines: _expanded ? null : widget.trimLines,
                overflow:
                    _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
                style: widget.appFontStyle != null
                    ? widget.appFontStyle!.getFontStyle()
                    : AppFontStyle(color: Colors.grey, fontSize: 12)
                        .getFontStyle()),
            if (isOverflow)
              GestureDetector(
                onTap: () {
                  setState(() => _expanded = !_expanded);
                },
                child: Text(_expanded ? 'Show less' : 'Show more',
                    style: AppFontStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold)
                        .getFontStyle()),
              ),
          ],
        );
      },
    );
  }
}
