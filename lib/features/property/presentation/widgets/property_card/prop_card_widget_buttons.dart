import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/utils/app_api.dart';
import 'package:super_app/features/profile/domain/usecases/save_leads_uc.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_functions/g_fun_phone.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../profile/presentation/controller/profile_bloc.dart';

class PropCardWidgetButtons extends StatelessWidget {
  const PropCardWidgetButtons(
      {super.key,
      required this.phone,
      this.height,
      required this.id,
      this.saveLeads = true,
      this.onPhone,
      this.padding});
  final String phone;
  final int id;
  final bool saveLeads;
  final double? height;
  final Function()? onPhone;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: height,
              child: ElevatedButton.icon(
                onPressed: () async {
                  if (saveLeads) {
                    if (App.userModel.token != null) {
                      context.read<ProfileBloc>().add(SaveLeadsEvent(
                          saveLeadsParameters:
                              SaveLeadsParameters(propertyID: id)));
                    }
                  }
                  if (onPhone != null) {
                    onPhone!();
                  }
                  await GFunPhone(phoneNumber: phone).openWhatsApp(
                      message:
                          '${S.of(context).whastapp_message}\n\n${AppApi.baseWebSiteUrl}/singleproperty/$id');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Image.asset(ImgAsset.whatsapp, width: 25),
                label: Text(S.of(context).whatsapp,
                    style: AppFontStyle(color: Colors.white, fontSize: 14)
                        .getFontStyle()),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: height,
              child: ElevatedButton.icon(
                onPressed: () async {
                  if (saveLeads) {
                    if (App.userModel.token != null) {
                      context.read<ProfileBloc>().add(SaveLeadsEvent(
                          saveLeadsParameters:
                              SaveLeadsParameters(propertyID: id)));
                    }
                  }
                  if (onPhone != null) {
                    onPhone!();
                  }
                  await GFunPhone(phoneNumber: phone).makePhoneCall();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.phone, color: Colors.white),
                label: Text(S.of(context).call,
                    style: AppFontStyle(color: Colors.white, fontSize: 15)
                        .getFontStyle()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
