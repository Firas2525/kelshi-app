import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app.dart';
import '../../configs/app_colors.dart';
import '../../configs/app_font_style.dart';
import '../../features/profile/domain/usecases/save_leads_uc.dart';
import '../../features/profile/presentation/controller/profile_bloc.dart';
import '../../generated/l10n.dart';
import '../general_functions/g_fun_phone.dart';
import '../utils/app_api.dart';
import '../utils/assets_manager.dart';

class GWidgetCallButtons extends StatelessWidget {
  const GWidgetCallButtons(
      {super.key,
      required this.phone,
      this.height,
      required this.id,
      this.saveLeads = true,
      required this.isProp,
      this.hideBook = true,
      this.onBook,
      this.padding});

  final String phone;
  final int id;
  final bool saveLeads;
  final double? height;
  final EdgeInsets? padding;
  final bool hideBook;
  // final Function()? onPhone;
  final bool isProp;
  final Function()? onBook;

  @override
  Widget build(BuildContext context) {
    return hideBook
        ? Padding(
            padding: padding ??
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        if (saveLeads) {
                          if (App.userModel.token != null) {
                            context.read<ProfileBloc>().add(SaveLeadsEvent(
                                saveLeadsParameters:
                                    SaveLeadsParameters(propertyID: id)));
                          }
                        }
                        await GFunPhone(phoneNumber: phone).makePhoneCall();
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(S.of(context).call,
                                style: AppFontStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14)
                                    .getFontStyle()),
                            SizedBox(width: 15),
                            Icon(Icons.phone, size: 20, color: Colors.white)
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        if (saveLeads) {
                          if (App.userModel.token != null) {
                            context.read<ProfileBloc>().add(SaveLeadsEvent(
                                saveLeadsParameters:
                                    SaveLeadsParameters(propertyID: id)));
                          }
                        }
                        if (isProp) {
                          await GFunPhone(phoneNumber: phone).openWhatsApp(
                              message:
                                  '${S.of(context).whastapp_message}\n\n${AppApi.baseWebSiteUrl}/singleproperty/$id');
                        } else {
                          await GFunPhone(phoneNumber: phone).openWhatsApp();
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.all(5),
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(S.of(context).whatsapp,
                                    style: AppFontStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14)
                                        .getFontStyle()),
                                SizedBox(width: 15),
                                SizedBox(
                                    height: 26,
                                    width: 26,
                                    child: Image.asset(ImgAsset.whatsapp,
                                        width: 10))
                              ],
                            )),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        : Padding(
            padding: padding ??
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        if (saveLeads) {
                          if (App.userModel.token != null) {
                            context.read<ProfileBloc>().add(SaveLeadsEvent(
                                saveLeadsParameters:
                                    SaveLeadsParameters(propertyID: id)));
                          }
                        }
                        await GFunPhone(phoneNumber: phone).makePhoneCall();
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.phone, size: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        if (saveLeads) {
                          if (App.userModel.token != null) {
                            context.read<ProfileBloc>().add(SaveLeadsEvent(
                                saveLeadsParameters:
                                    SaveLeadsParameters(propertyID: id)));
                          }
                        }
                        if (isProp) {
                          await GFunPhone(phoneNumber: phone).openWhatsApp(
                              message:
                                  '${S.of(context).whastapp_message}\n\n${AppApi.baseWebSiteUrl}/singleproperty/$id');
                        } else {
                          await GFunPhone(phoneNumber: phone).openWhatsApp();
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.all(5),
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: SizedBox(
                                height: 10,
                                width: 10,
                                child:
                                    Image.asset(ImgAsset.whatsapp, width: 10))),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        onBook!();
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            S.of(context).BookNow,
                            style: AppFontStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ).getFontStyle(),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}
