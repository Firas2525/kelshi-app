import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/core/utils/app_api.dart';
import 'package:super_app/core/utils/assets_manager.dart';
import 'package:super_app/features/save/domain/usecases/save_prop_uc.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:super_app/features/save/presentation/controller/save_bloc.dart';

import '../../../../core/general_functions/g_fun_convert.dart';
import '../../../../core/general_functions/g_fun_phone.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../generated/l10n.dart';
import '../../../profile/domain/usecases/save_leads_uc.dart';

class ObjCardWidget extends StatelessWidget {
  const ObjCardWidget(
      {super.key,
      required this.title,
      required this.imgPath,
      required this.onPress,
      this.price,
      this.km,
      this.timeToTime,
      this.rate,
      this.bedrooms,
      this.bathrrooms,
      this.address,
      required this.id,
      this.phone});

  final Function() onPress;
  final String title;
  final String? price;
  final double? km;
  final String? address;
  final List? timeToTime;
  final String? imgPath;
  final double? rate;
  final int? bedrooms;
  final int? bathrrooms;
  final String? phone;
  final int id;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: onPress,
      child: Container(
        decoration: BoxDecoration(
          color: isLight ? Colors.white : null,
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                      border: Border(
                          bottom:
                              BorderSide(color: AppColors.primary, width: 0.4)),
                      image: imgPath == null
                          ? DecorationImage(
                              image: AssetImage(ImgAsset.apiPropProduct),
                              fit: BoxFit.cover)
                          : DecorationImage(
                              image: NetworkImage(imgPath!), fit: BoxFit.cover),
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(10))),
                ),
                if (App.userModel.token != null)
                  BlocBuilder<SaveBloc, SaveState>(
                    buildWhen: (previous, current) =>
                        previous.savePropRequestState !=
                        current.savePropRequestState,
                    builder: (context, state) {
                      return Padding(
                        padding: EdgeInsets.all(10),
                        child: InkWell(
                          onTap: () {
                            context.read<SaveBloc>().add(SavePropEvent(
                                savePropParameters:
                                    SavePropParameters(propID: id)));
                          },
                          child: CircleAvatar(
                            radius: 19,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: state.propSaveList
                                      .map((e) => e.id ?? 0)
                                      .toList()
                                      .contains(id)
                                  ? Colors.orange
                                  : Theme.of(context).scaffoldBackgroundColor,
                              child: id == state.savePropID
                                  ? SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: GWidgetLoadingCircle(
                                        color: isLight
                                            ? Colors.black
                                            : Colors.white,
                                      ))
                                  : Icon(
                                      Icons.bookmark_add_outlined,
                                      color:
                                          isLight ? Colors.black : Colors.white,
                                    ),
                            ),
                          ),
                        ),
                      );
                    },
                  )
              ],
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    price != null && price.toString() != ""
                        ? Text('$price',
                            style: AppFontStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary)
                                .getFontStyle())
                        : Text(S.of(context).price_not_announced,
                            style: AppFontStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary)
                                .getFontStyle()),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(title,
                              maxLines: 1,
                              overflow: TextOverflow.clip,
                              style: AppFontStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ).getFontStyle()),
                        ),
                        if (km != null)
                          Row(
                            children: [
                              Icon(Icons.location_searching_sharp,
                                  size: 10,
                                  color: Colors.white.withValues(alpha: 0.5)),
                              SizedBox(width: 4),
                              Text("$km ${S.of(context).km}",
                                  maxLines: 1,
                                  style: AppFontStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w300,
                                          color: isLight
                                              ? Colors.black
                                                  .withValues(alpha: 0.5)
                                              : Colors.white
                                                  .withValues(alpha: 0.5))
                                      .getFontStyle()),
                            ],
                          )
                      ],
                    ),
                    if (address != null)
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 18,
                            color: isLight
                                ? Colors.black.withValues(alpha: 0.4)
                                : Colors.white.withValues(alpha: 0.4),
                          ),
                          Text('$address',
                              maxLines: 1,
                              style: AppFontStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w300,
                                      color: isLight
                                          ? Colors.black.withValues(alpha: 0.6)
                                          : Colors.white.withValues(alpha: 0.6))
                                  .getFontStyle())
                        ],
                      ),
                    if (timeToTime != null)
                      Row(
                        children: [
                          Icon(
                            Icons.watch_later_outlined,
                            color: AppColors.primary,
                            size: 18,
                          ),
                          SizedBox(width: 4),
                          timeToTime?[0] == null || timeToTime?[1] == null
                              ? Text(S.of(context).NoTimeScheduled,
                                  style: AppFontStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w300,
                                          color: AppColors.primary)
                                      .getFontStyle())
                              : Text(
                                  '${S.of(context).From} ${GFunConvert.convertTimeFormat(timeToTime![0])} ${S.of(context).TO} ${GFunConvert.convertTimeFormat(timeToTime![1])}',
                                  style: AppFontStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w300,
                                          color: AppColors.primary)
                                      .getFontStyle())
                        ],
                      ),
                    if (bedrooms != null && bathrrooms != null)
                      Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.bed_outlined,
                                size: 15,
                                color: AppColors.primary,
                              ),
                              // Image.asset(ImgAsset.bedrooms,
                              //     width: 14, height: 16),
                              SizedBox(width: 4),
                              Text('$bedrooms',
                                  style: AppFontStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.primary)
                                      .getFontStyle())
                            ],
                          ),
                          SizedBox(width: 15),
                          Row(
                            children: [
                              const Icon(
                                Icons.bathtub_outlined,
                                size: 15,
                                color: AppColors.primary,
                              ),
                              SizedBox(width: 4),
                              Text(' $bathrrooms',
                                  style: AppFontStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.primary)
                                      .getFontStyle())
                            ],
                          ),
                          //SizedBox(height: 5),
                        ],
                      ),
                    if (phone != null)
                      Container(
                        // color: Colors.red,
                        padding: EdgeInsets.only(top: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: GWidgetButton(
                                backgroundColor: Colors.transparent,
                                border: Border.all(
                                  color: AppColors.primary,
                                  width: 1,
                                ),
                                text: S.of(context).phoneNumber,
                                colorText: AppColors.primary,
                                width: 100,
                                padding: 0,
                                raduis: 20,
                                fontSize: 11,
                                widget: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  child: Icon(
                                    Icons.phone,
                                    color: AppColors.primary,
                                    size: 15,
                                  ),
                                ),
                                heigth: 35,
                                onPressed: () async {
                                  if (App.userModel.token != null) {
                                    context.read<ProfileBloc>().add(
                                        SaveLeadsEvent(
                                            saveLeadsParameters:
                                                SaveLeadsParameters(
                                                    propertyID: id)));
                                  }
                                  await GFunPhone(phoneNumber: phone!)
                                      .makePhoneCall();
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () async {
                                if (App.userModel.token != null) {
                                  context.read<ProfileBloc>().add(
                                      SaveLeadsEvent(
                                          saveLeadsParameters:
                                              SaveLeadsParameters(
                                                  propertyID: id)));
                                }
                                await GFunPhone(phoneNumber: phone!).openWhatsApp(
                                    message:
                                        '${S.of(context).whastapp_message}\n\n${AppApi.baseWebSiteUrl}/singleproperty/$id');
                              },
                              child: CircleAvatar(
                                radius: 20,
                                backgroundColor: AppColors.greenColor,
                                child: Image(
                                  image: AssetImage(ImgAsset.whatsIcon),
                                  width: 25,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    SizedBox(),
                    if (rate != null)
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 16),
                          Icon(Icons.star, color: Colors.amber, size: 16),
                          Icon(Icons.star, color: Colors.amber, size: 16),
                          Icon(Icons.star_outline,
                              color: isLight
                                  ? Colors.black.withValues(alpha: 0.2)
                                  : Colors.white.withValues(alpha: 0.2),
                              size: 16),
                          SizedBox(width: 5),
                          Text('4 (1900)',
                              style: AppFontStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                      color: isLight
                                          ? Colors.black.withValues(alpha: 0.5)
                                          : Colors.white.withValues(alpha: 0.5))
                                  .getFontStyle())
                        ],
                      )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
