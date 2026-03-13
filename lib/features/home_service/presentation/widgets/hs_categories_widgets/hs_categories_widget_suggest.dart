import 'package:flutter/material.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../core/general_models/home_service_model/g_model_service.dart';
import '../hs_widget_service_card.dart';

class HsCategoriesWidgetSuggest extends StatelessWidget {
  const HsCategoriesWidgetSuggest({
    super.key,
    required this.services,
    required this.loading,
  });

  final List<GModelService> services;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).suggested_items,
          style: AppFontStyle(fontSize: 18).getFontStyle(),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 340,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: loading
                ? _buildLoadingList(context)
                : _buildServicesList(context),
          ),
        ),
      ],
    );
  }

  Widget _buildServicesList(BuildContext context) {
    if (services.isEmpty) {
      return const Center(
        key: ValueKey('empty_list'),
        child: Text(''), // or some "no data" message if you want
      );
    }

    return ListView.builder(
      key: const ValueKey('suggest_list'),
      scrollDirection: Axis.horizontal,
      itemCount: services.length,
      itemBuilder: (context, index) =>
          HsWidgetServiceCard(homeServiceModel: services[index]),
    );
  }

  Widget _buildLoadingList(BuildContext context) {
    const int skeletonCount = 4;
    return ListView.builder(
      key: const ValueKey('loading_list'),
      scrollDirection: Axis.horizontal,
      itemCount: skeletonCount,
      itemBuilder: (context, index) => const HsWidgetServiceCardSkelton(),
    );
  }
}
