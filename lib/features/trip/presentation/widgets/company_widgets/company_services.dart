import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../healthcare/presentation/screens/clinic_info_scr.dart';
import '../../../data/models/company_model.dart';

class CompanyServices extends StatelessWidget {
  const CompanyServices({super.key, required this.company});

  final CompanyModel company;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              S.of(context).Services,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
              overflow: TextOverflow.ellipsis,
            )),
        SizedBox(
          height: 10,
        ),
        company.services.isEmpty?
        Padding(padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            S.of(context).noItems,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: isLight?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0.6)),
            overflow: TextOverflow.ellipsis,
          ),
        ):
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.start,
          children: List.generate(
            company.services.length,
            (index) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 10,
                ),
                Image.asset(
                  ImgAsset.bus3Icon,
                  height: 24.5,
                  width: 24.5,
                  color: isLight?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0.6),
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  company.services[index].name ?? "",
                  style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                      color: isLight?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0.6)),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 5,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
      ],
    );
  }
}
