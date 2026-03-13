import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_map.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/company_model.dart';

class CompanyMainDetails extends StatelessWidget {
  const CompanyMainDetails({super.key, required this.company});

  final CompanyModel company;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(S.of(context).LocationOnTheMap
              ,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
              overflow: TextOverflow.ellipsis,
            )),
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GWidgetMap(
              latitude: company.lat!,
              longitude: company.lng!),
        ),
        SizedBox(
          height: 20,
        ),
        Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Container(
              height: 86,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: isLight
                      ? Colors.grey.withValues(alpha: 0.1)
                      : Colors.white12,
                  border: Border.all(
                      color: isLight
                          ? Colors.grey.withValues(alpha: 0.5)
                          : Colors.white24)),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(company.logo),
                    onBackgroundImageError: (exception, stackTrace) {},
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(company.name,
                            style: AppFontStyle(
                                    fontWeight: FontWeight.w400, fontSize: 16)
                                .getFontStyle()),
                        Text(
                          company.description.toString()
                              .replaceAll('&nbsp', ' ')
                              .replaceAll(';', ' '),
                          style: AppFontStyle(
                            fontWeight: FontWeight.w400,
                            color: isLight?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0.6),
                            fontSize: 10,
                          ).getFontStyle(),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            )),
        SizedBox(
          height: 15,
        ),
      ],
    );
  }
}
