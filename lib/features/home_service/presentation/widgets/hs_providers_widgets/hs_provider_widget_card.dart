import 'package:flutter/material.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/utils/assets_manager.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_functions/g_fun_convert.dart';
import '../../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../../core/general_widgets/g_widget_infinit_list.dart';
import '../../../../../generated/l10n.dart';
import '../../../../salon/presentation/widgets/review_widgets/review_widget_total.dart';
import '../../../../user/presentation/screens/login_scr.dart';
import '../../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../screens/hs_book_scr.dart';
import '../hs_widget_save_icon.dart';
import '../hs_widget_service_card.dart';

class HsWidgetServicesList extends StatelessWidget {
  const HsWidgetServicesList(
      {super.key,
      required this.loading,
      required this.onEnd,
      required this.isEnd,
      required this.services,
      required this.padding});
  final bool loading;
  final Function() onEnd;
  final bool isEnd;
  final List<GModelService> services;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: !loading && services.isEmpty
            ? Center(
                child: Text(S.of(context).NoItemsYet,
                    style: AppFontStyle().getFontStyle()),
              )
            : Padding(
                padding: padding,
                child: GWidgetInfinteList(
                    onEnd: onEnd,
                    isLoading: loading,
                    items: List.generate(
                        services.length,
                        (index) => HsWidgetServiceCard(
                              homeServiceModel: services[index],
                              width: double.infinity,
                              margin: EdgeInsets.only(
                                  bottom: 15, left: 5, right: 5),
                            )
                        //  HsProviderWidgetCard(
                        //     homeServiceModel: services[index])

                        ),
                    isEnd: isEnd,
                    isScroll: true),
              ));
  }
}

class HsProviderWidgetCard extends StatelessWidget {
  const HsProviderWidgetCard({super.key, required this.homeServiceModel});
  final GModelService homeServiceModel;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GestureDetector(
      onTap: () async {
        await Navigator.pushNamed(context, HsBookScr.route,
            arguments:
                HsBookArgu(serviceID: homeServiceModel.id ?? -1).toArgu());
        // if (App.userModel.token == null) {
        //   Navigator.pushNamed(context, LoginScr.route);
        //   return;
        // } else {
        //   await Navigator.pushNamed(context, HsBookScr.route,
        //       arguments:
        //           HsBookArgu(serviceID: homeServiceModel.id ?? -1).toArgu());
        // }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        width: double.infinity,
        // height: homeServiceModel.id != null ? 250 : 195,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isLight ? Colors.white : Colors.white12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (homeServiceModel.id != null && App.userModel.token != null)
              HsWidgetSaveIcon(
                  id: homeServiceModel.id!,
                  padding: EdgeInsets.only(bottom: 5)),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(homeServiceModel.name ?? S.of(context).Services,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppFontStyle(fontWeight: FontWeight.bold)
                              .getFontStyle()),
                      if (homeServiceModel.price != null)
                        Text(
                            '${GFunConvert.convertPriceType(homeServiceModel.priceType)} : ${homeServiceModel.price ?? S.of(context).price_not_announced}',
                            style: AppFontStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold)
                                .getFontStyle()),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: Colors.grey,
                            size: 19,
                          ),
                          Expanded(
                            child: Text(
                                homeServiceModel.business?.address ??
                                    S.of(context).noLocation,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppFontStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400)
                                    .getFontStyle()),
                          ),
                        ],
                      ),
                      // SizedBox(height: 8),
                      // LocationWidget(size: 15, timeInfo: 'from 3 Am to 2 PM'),
                      SizedBox(height: 8),
                      ReviewWidgetTotal(
                          avgRate: double.parse(homeServiceModel.rate ?? '0'),
                          totalReviews: homeServiceModel.reviw?.length ?? 0),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: homeServiceModel.image == null
                          ? DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage(ImgAsset.serviceDefaultImage))
                          : DecorationImage(
                              fit: BoxFit.cover,
                              image: NetworkImage(homeServiceModel.image!))),
                  child: Opacity(
                    opacity: 0.6,
                    child: SizedBox(width: 110, height: 110, child: Center()),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            GWidgetCallButtons(
              padding: EdgeInsets.symmetric(vertical: 5),
              phone: homeServiceModel.business?.phone ?? '',
              isProp: false,
              id: -1,
              saveLeads: false,
              onBook: () async {
                if (App.userModel.token == null) {
                  Navigator.pushNamed(context, LoginScr.route);
                  return;
                } else {
                  await Navigator.pushNamed(context, HsBookScr.route,
                      arguments:
                          HsBookArgu(serviceID: homeServiceModel.id ?? -1)
                              .toArgu());
                }
              },
            )
          ],
        ),
      ),
    );
  }
}
