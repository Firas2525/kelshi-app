import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../generated/l10n.dart';

class ReviewWidgetSummary extends StatelessWidget {
  /// All ratings, each should be between 1 and 5
  final List<int> ratings;
  final EdgeInsets? padding;

  const ReviewWidgetSummary({
    super.key,
    required this.ratings,
    this.padding,
  });

  int get _totalReviews => ratings.length;

  /// Average rating from all ratings
  double get _averageRating {
    if (_totalReviews == 0) return 0;
    final sum = ratings.fold<int>(0, (prev, r) => prev + r);
    return sum / _totalReviews;
  }

  /// Build counts list for [5★, 4★, 3★, 2★, 1★]
  List<int> get _starCounts {
    final counts = List<int>.filled(5, 0);
    for (final r in ratings) {
      if (r >= 1 && r <= 5) {
        final index = 5 - r; // 5★ -> 0, 4★ -> 1, ..., 1★ -> 4
        counts[index] += 1;
      }
    }
    return counts;
  }

  double _percentFor(int stars) {
    if (_totalReviews == 0) return 0;
    final counts = _starCounts;
    final index = 5 - stars;
    return counts[index] / _totalReviews;
  }

  @override
  Widget build(BuildContext context) {
    final avg = _averageRating;
    final counts = _starCounts;

    return Container(
      margin: padding ?? const EdgeInsets.symmetric(horizontal: 20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----- Average number -----
            Text(
              avg.toStringAsFixed(1),
              style: AppFontStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ).getFontStyle(),
            ),
            const SizedBox(height: 6),

            // ----- Stars row + total reviews -----
            Row(
              children: [
                Row(
                  children: List.generate(5, (index) {
                    final starNumber = index + 1;
                    return Icon(
                      Icons.star,
                      size: 24,
                      color: starNumber <= avg.round()
                          ? AppColors.rateColor
                          : Colors.grey.shade300,
                    );
                  }),
                ),
                const SizedBox(width: 8),
                Opacity(
                  opacity: 0.6,
                  child: Text(
                    '$_totalReviews ${S.of(context).Reviews}',
                    style: AppFontStyle().getFontStyle(),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ----- Bars for 5★ down to 1★ -----
            Column(
              children: List.generate(5, (index) {
                final stars = 5 - index; // 5★ -> first row
                final percent = _percentFor(stars);
                return _RatingBarRow(
                  stars: stars,
                  percent: percent,
                  count: counts[5 - stars],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingBarRow extends StatelessWidget {
  final int stars;
  final double percent; // 0.0–1.0
  final int count;

  const _RatingBarRow({
    required this.stars,
    required this.percent,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final int percentText = (percent * 100).round();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          // "5"
          Text(
            stars.toString(),
            style: AppFontStyle(fontWeight: FontWeight.bold).getFontStyle(),
          ),
          const SizedBox(width: 12),

          // Progress bar
          Expanded(
            child: SizedBox(
              height: 8,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: percent.clamp(0.0, 1.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 12),

          // "60% (120)"
          Text(
            '$percentText% ($count)',
            style: AppFontStyle().getFontStyle(),
          ),
        ],
      ),
    );
  }
}
