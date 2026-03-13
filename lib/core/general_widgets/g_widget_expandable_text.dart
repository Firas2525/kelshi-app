import 'package:flutter/material.dart';

import '../../generated/l10n.dart';

class ExpandableText extends StatefulWidget {
  const ExpandableText(
      {super.key,
      required this.text,
      required this.style,
      this.linkStyle,
      this.collapsedMaxLines = 1});

  final String text;
  final TextStyle style;
  final TextStyle? linkStyle;
  final int collapsedMaxLines;

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText>
    with TickerProviderStateMixin {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Detect overflow for the collapsed state
        final textPainter = TextPainter(
          text: TextSpan(text: widget.text, style: widget.style),
          textDirection: Directionality.of(context),
          maxLines: widget.collapsedMaxLines,
          ellipsis: '…',
        )..layout(maxWidth: constraints.maxWidth);

        final bool hasOverflow = textPainter.didExceedMaxLines;

        return AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topLeft,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.text,
                style: widget.style,
                overflow: TextOverflow.visible,
                maxLines:  null ,
              ),
            /*  if (hasOverflow)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: InkWell(
                    onTap: () => setState(() => _expanded = !_expanded),
                    child: Opacity(
                      opacity: 0.8,
                      child: Text(
                        _expanded
                            ? S.of(context).show_less
                            : S.of(context).show_more,
                        style: widget.linkStyle ??
                            widget.style
                                .copyWith(decoration: TextDecoration.underline),
                      ),
                    ),
                  ),
                ),*/
            ],
          ),
        );
      },
    );
  }
}
