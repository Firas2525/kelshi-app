import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/features/salon/domain/usecases/add_review_uc.dart';
import 'package:super_app/features/salon/presentation/controller/salon_bloc.dart';
import 'package:super_app/features/salon/presentation/widgets/review_widgets/review_widget_add.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/service_model/review_model/review_model.dart';

class ReviewWidgetReviews extends StatefulWidget {
  final List<ReviewModel> reviews;
  final EdgeInsets padding;
  final int? businessID;
  final bool loading;
  final int maxToShow;

  const ReviewWidgetReviews({
    super.key,
    required this.reviews,
    this.padding = const EdgeInsets.all(12),
    this.businessID,
    required this.loading,
    this.maxToShow = 3,
  });

  @override
  State<ReviewWidgetReviews> createState() => _ReviewWidgetReviewsState();
}

class _ReviewWidgetReviewsState extends State<ReviewWidgetReviews>
    with TickerProviderStateMixin {
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    final hasMoreThanMax = widget.reviews.length > widget.maxToShow;
    final visibleReviews = _showAll
        ? widget.reviews
        : widget.reviews.take(widget.maxToShow).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header + internal See all / See less toggle
        Row(
          children: [
            Text(
              S.of(context).Reviews,
              style: AppFontStyle(fontSize: 16.8).getFontStyle(),
            ),
            const Spacer(),
            if (hasMoreThanMax)
              Opacity(
                opacity: 0.6,
                child: TextButton(
                  onPressed: () => setState(() => _showAll = !_showAll),
                  child: Text(
                      _showAll
                          ? (S.of(context).seeless)
                          : '${S.of(context).SeeAll} (${widget.reviews.length})',
                      style: AppFontStyle().getFontStyle()),
                ),
              ),
          ],
        ),
        const SizedBox(height: 15),

        // Empty state
        widget.reviews.isEmpty
            ? Text(S.of(context).noreviewsyet,
                style: AppFontStyle().getFontStyle())
            : Column(children: [
                Container(
                  decoration: BoxDecoration(
                    color: isLight
                        ? Colors.grey.withValues(alpha: 0.05)
                        : Colors.white12,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.68),
                      width: 0.4,
                    ),
                  ),
                  child: AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    alignment: Alignment.topCenter,
                    clipBehavior: Clip.none,
                    child: Column(
                      children: List.generate(
                        visibleReviews.length,
                        (index) => ReviewCard(review: visibleReviews[index]),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ]),

        // Add review
        if (App.userModel.token != null && widget.businessID != null)
          ReviewWidgetAdd(
            loading: widget.loading,
            onSubmit: (review) async {
              if (review != null) {
                context.read<SalonBloc>().add(
                      AddReviewEvent(
                        addReviewParameters: AddReviewParameters(
                          rate: review.rate,
                          review: review.text,
                          businessID: widget.businessID!,
                          type: 'salone',
                        ),
                      ),
                    );
              }
            },
          ),
      ],
    );
  }
}

class ReviewCard extends StatelessWidget {
  final ReviewModel review;
  const ReviewCard({super.key, required this.review, this.padding});
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.withValues(alpha: 0.68),
            width: 0.4,
          ),
        ),
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Avatar(
              name: review.user?.name ?? '',
              imageUrl: review.user?.image ?? '',
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.user?.name ?? '',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  _Stars(rating: double.tryParse(review.rate ?? '0') ?? 0),
                  const SizedBox(height: 8),
                  Text(
                    review.review ?? '',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String name;
  final String? imageUrl;
  const _Avatar({required this.name, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final initials = name.isNotEmpty
        ? name
            .trim()
            .split(RegExp(r'\s+'))
            .take(2)
            .map((p) => p.characters.first)
            .join()
            .toUpperCase()
        : '?';

    return CircleAvatar(
      radius: 24,
      backgroundColor:
          Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
      backgroundImage: (imageUrl != null && imageUrl!.startsWith('http'))
          ? NetworkImage(imageUrl!)
          : null,
      child: (imageUrl == null || !imageUrl!.startsWith('http'))
          ? Text(initials, style: const TextStyle(fontWeight: FontWeight.bold))
          : null,
    );
  }
}

/// Simple 5-star with half-stars
class _Stars extends StatelessWidget {
  final double rating; // e.g., 4.5
  const _Stars({required this.rating});

  @override
  Widget build(BuildContext context) {
    final clamped = rating.clamp(0, 5).toDouble();
    final full = clamped.floor();
    final frac = clamped - full;
    final hasHalf = frac >= 0.25 && frac < 0.75;

    final icons = <Widget>[];
    for (int i = 0; i < 5; i++) {
      IconData icon;
      if (i < full) {
        icon = Icons.star;
      } else if (i == full && hasHalf) {
        icon = Icons.star_half;
      } else {
        icon = Icons.star_border;
      }
      icons.add(Icon(icon, size: 18, color: Colors.yellow));
    }

    return Row(
      children: [
        ...icons,
        const SizedBox(width: 6),
        Text(clamped
            .toStringAsFixed(clamped.truncateToDouble() == clamped ? 0 : 1)),
      ],
    );
  }
}
