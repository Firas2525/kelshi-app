import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/features/profile/presentation/widgets/faq_widgets/faq_widget_card.dart';

import '../../../../generated/l10n.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});
  static const route = '/FaqScreen';

  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
        title: S.of(context).FAQ,
        widget: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: ListView(
                children: List.generate(
              12,
              (index) => FAQTile(
                  question: S.of(context).FaqQuestionText,
                  answer: S.of(context).LoremIpsumShort),
            ))));
  }
}
