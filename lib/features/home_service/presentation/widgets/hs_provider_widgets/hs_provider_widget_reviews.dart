import 'package:flutter/material.dart';
import '../../../../salon/data/models/service_model/review_model/review_model.dart';
import '../../../../salon/data/models/service_model/review_model/user.dart';
import '../../../../salon/presentation/widgets/review_widgets/review_widget_reviews.dart';
import '../../../../salon/presentation/widgets/review_widgets/review_widget_summary.dart';

class HsProviderWidgetReviews extends StatelessWidget {
  const HsProviderWidgetReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ReviewWidgetSummary(ratings: [900, 500, 300, 120, 80]),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: Colors.grey.withValues(alpha: 0.68), width: 0.4)),
            child: Column(
              children: List.generate(
                  12,
                  (index) => ReviewCard(
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                      review: ReviewModel(
                          review: 'Hello',
                          rate: '',
                          user: User(name: 'USER1')))),
            ),
          )
        ],
      ),
    );
  }
}
