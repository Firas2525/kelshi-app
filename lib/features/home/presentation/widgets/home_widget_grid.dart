import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/general_widgets/g_widget_prop_grid.dart';
import '../../data/models/business_model/business_model.dart';
import '../../data/models/prop_model/prop_model.dart';

class HomeWidgetGrid extends StatelessWidget {
  const HomeWidgetGrid(
      {super.key,
      required this.isPropLoading,
      required this.isPharmLoading,
      required this.isClinicLoading,
      required this.isSalonLoading,
      required this.currentPage,
      required this.propList,
      required this.pharmList,
      required this.clinicList,
      required this.salonList});
  final bool isPropLoading;
  final bool isPharmLoading;
  final bool isClinicLoading;
  final bool isSalonLoading;
  final int currentPage;

  final List<PropModel> propList;
  final List<BusinessModel> pharmList;
  final List<BusinessModel> clinicList;
  final List<BusinessModel> salonList;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Expanded(
      child: (currentPage == 0 && isPropLoading ||
              currentPage == 1 && isPharmLoading ||
              currentPage == 2 && isClinicLoading ||
              currentPage == 3 && isSalonLoading)
          ? SizedBox(
              child:
                  Center(child: GWidgetLoadingCircle(color: AppColors.primary)))
          : Padding(
              padding: EdgeInsets.all(5),
              child: propList.isEmpty
                  ? Column(
                      children: [
                        SizedBox(height: 20),
                        Icon(Icons.hourglass_empty,
                            size: 35,
                            color: isLight ? Colors.black54 : Colors.white60),
                        SizedBox(height: 15),
                        Text('No Items yet',
                            style: AppFontStyle(
                                    color: isLight
                                        ? Colors.black54
                                        : Colors.white60,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400)
                                .getFontStyle())
                      ],
                    )
                  : GWidgetPropGrid(
                      isScroll: true,
                      isLoading: isPropLoading,
                      propList: propList)),
    );
  }
}
