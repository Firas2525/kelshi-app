import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';

/// Result model (nullable when cancelled)
class ReviewResult {
  final int rate; // 1..5
  final String text; // REQUIRED
  ReviewResult({required this.rate, required this.text});
}

/// Call this to open the dialog. Returns null if user cancels.
Future<ReviewResult?> showReviewDialog(BuildContext context) {
  int selectedStars = 0; // 0 means not chosen yet
  final controller = TextEditingController();
  String? error; // inline validation text (for stars or review)

  return showDialog<ReviewResult?>(
    context: context,
    barrierDismissible: false, // force explicit Cancel/Submit
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          Widget star(int i) {
            final filled = i <= selectedStars;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedStars = i;
                  error = null;
                });
              },
              child: Icon(
                filled ? Icons.star : Icons.star_border,
                color: Colors.orange,
              ),
            );
          }

          void validateAndSubmit() {
            final text = controller.text.trim();
            if (selectedStars == 0) {
              setState(() => error = S.of(context).please_select_a_rating_from);
              return;
            }
            if (text.isEmpty) {
              setState(
                  () => error = S.of(context).please_write_your_review_text);
              return;
            }
            Navigator.of(context)
                .pop(ReviewResult(rate: selectedStars, text: text));
          }

          return AlertDialog(
            backgroundColor: Colors.white,
            title: Text(S.of(context).leave_a_review,
                style: AppFontStyle(color: Colors.black).getFontStyle()),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(S.of(context).your_rating,
                    style: AppFontStyle(color: Colors.black).getFontStyle()),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(5, (i) => star(i + 1)),
                ),
                const SizedBox(height: 12),
                Text(S.of(context).WriteYourReview,
                    style: AppFontStyle(color: Colors.black).getFontStyle()),
                const SizedBox(height: 6),
                TextField(
                  controller: controller,
                  style: AppFontStyle(color: Colors.black).getFontStyle(),
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: S.of(context).WriteYourReview,
                    hintStyle: AppFontStyle(color: Colors.black).getFontStyle(),
                    border: const OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => validateAndSubmit(),
                ),
                if (error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    error!,
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 12),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () =>
                    Navigator.of(context).pop(null), // return nothing
                child: Text(S.of(context).Cancel,
                    style: AppFontStyle(color: Colors.black).getFontStyle()),
              ),
              FilledButton(
                style:
                    FilledButton.styleFrom(backgroundColor: AppColors.primary),
                onPressed: validateAndSubmit,
                child: Text(S.of(context).Add,
                    style: AppFontStyle(color: Colors.white).getFontStyle()),
              ),
            ],
          );
        },
      );
    },
  );
}

/// Example usage inside a widget (with loading on the button)
class ReviewWidgetAdd extends StatefulWidget {
  const ReviewWidgetAdd(
      {super.key, required this.onSubmit, required this.loading});
  final bool loading;

  /// Your submit handler (e.g., call API). It can be async.
  final Future<void> Function(ReviewResult? review) onSubmit;

  @override
  State<ReviewWidgetAdd> createState() => _ReviewWidgetAddState();
}

class _ReviewWidgetAddState extends State<ReviewWidgetAdd> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
        onPressed: () async {
          final result = await showReviewDialog(context);
          await widget.onSubmit(result);
        },
        child: widget.loading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(S.of(context).AddYourReview,
                style: AppFontStyle(
                        color: Colors.black, fontWeight: FontWeight.bold)
                    .getFontStyle()),
      ),
    );
  }
}
