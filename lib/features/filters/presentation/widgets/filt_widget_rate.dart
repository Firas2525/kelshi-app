import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_divider.dart';

import '../../../../configs/app_font_style.dart';

class FiltWidgetRate extends StatelessWidget {
  const FiltWidgetRate({
    super.key,
    required this.title,
    required this.max,
    required this.min,
    required this.showText,
    required this.onRangeChanged,
    required this.range,
  });
  final String title;
  final double max;
  final double min;
  final String showText;
  final RangeValues range;
  final Function(RangeValues range) onRangeChanged;

  @override
  Widget build(BuildContext context) {
    log('RANGES: $min $max');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GWidgetDivider(),
        Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style:
                      AppFontStyle(fontSize: 16.8, fontWeight: FontWeight.w400)
                          .getFontStyle()),
              SizedBox(height: 15),
              RangeSliderExample(
                max: max,
                min: min,
                showText: showText,
                range: range,
                onRangeChanged: (range) {
                  onRangeChanged(range);
                },
              )
            ],
          ),
        )
      ],
    );
  }
}

class RangeSliderExample extends StatefulWidget {
  const RangeSliderExample(
      {super.key,
      required this.max,
      required this.min,
      required this.showText,
      required this.onRangeChanged,
      required this.range});
  final double max;
  final double min;
  final RangeValues range;
  final String showText;
  final Function(RangeValues range) onRangeChanged;

  @override
  State<RangeSliderExample> createState() => _RangeSliderExampleState();
}

class _RangeSliderExampleState extends State<RangeSliderExample> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
                widget.showText
                    .replaceAll('text', widget.range.start.toInt().toString()),
                style: AppFontStyle().getFontStyle()),
            Text(
                widget.showText
                    .replaceAll('text', widget.range.end.toInt().toString()),
                style: AppFontStyle().getFontStyle()),
          ],
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 5,
              activeTrackColor: Colors.deepOrange,
              inactiveTrackColor: Colors.grey.shade800,
              thumbColor: Colors.deepOrange,
              overlayColor: Colors.deepOrange.withValues(alpha: 0.2),
            ),
            child: RangeSlider(
              values: widget.range,
              min: widget.min,
              max: widget.max,
              divisions: 100,
              labels: RangeLabels(
                widget.showText
                    .replaceAll('text', '${widget.range.start.toInt()}'),
                widget.showText
                    .replaceAll('text', '${widget.range.end.toInt()}'),
              ),
              onChanged: (values) {
                widget.onRangeChanged(values);
              },
            ),
          ),
        ),
      ],
    );
  }
}
