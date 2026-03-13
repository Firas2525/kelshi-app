import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';

class ExpandableFilterWidget extends StatefulWidget {
  final String title;
  final String description;
  final bool isLight;

  const ExpandableFilterWidget({
    Key? key,
    required this.title,
    required this.description, required this.isLight,
  }) : super(key: key);

  @override
  State<ExpandableFilterWidget> createState() =>
      _ExpandableFilterWidgetState();
}

class _ExpandableFilterWidgetState extends State<ExpandableFilterWidget>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      padding:const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------- Title + Arrow ----------
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Expanded(
                  child: Text(
                    widget.title,
                    maxLines: isExpanded ? null : 2,
                    overflow:
                    isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                    style:  TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color:isExpanded ?
                        AppColors.primary:
                        widget.isLight?Colors.black:Colors.white ),
                  ),
                ),

                const SizedBox(width: 8),

                // Arrow
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 26,
                ),
              ],
            ),
          ),

          // ---------- Description ----------
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                widget.description.toString()
                    .replaceAll('&nbsp', ' ')
                    .replaceAll(';', ''),
                style: TextStyle(
                  fontSize: 14,
                  color: widget.isLight
                      ? Colors.black.withOpacity(0.6)
                      : Colors.white.withOpacity(0.6),
                ),
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }
}
