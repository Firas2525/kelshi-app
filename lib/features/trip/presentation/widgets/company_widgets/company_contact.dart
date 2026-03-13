import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_functions/g_fun_phone.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/company_model.dart';

class CompanyContact extends StatelessWidget {
  const CompanyContact({super.key, required this.company});

  final CompanyModel company;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: GWidgetButton(
            backgroundColor: AppColors.primary,
            onPressed: () async {
              await GFunPhone(phoneNumber: company.phone).makePhoneCall();
            },
            width: MediaQuery.of(context).size.width,
            raduis: 125,
            widget: Row(
              children: [
                Image.asset(
                  ImgAsset.callIcon,
                  height: 20.4,
                  width: 20.4,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Text(
                  S.of(context).ShowMobileNumber,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: GWidgetButton(
            backgroundColor: Color(0xff25D366),
            onPressed: () async {
              await GFunPhone(phoneNumber: company.phone)
                  .openWhatsApp(message: '');
            },
            width: MediaQuery.of(context).size.width,
            raduis: 125,
            widget: Row(
              children: [
                Image.asset(
                  ImgAsset.whatsIcon,
                  height: 20.4,
                  width: 20.4,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Text(
                  S.of(context).whatsapp,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
