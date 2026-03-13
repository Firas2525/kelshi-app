import 'package:flutter/material.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/company.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../generated/l10n.dart';

class CompanyWidgetDetail extends StatelessWidget {
  const CompanyWidgetDetail(
      {super.key,
      required this.company,
      required this.naviIndex,
      required this.onNavi});
  final Company company;
  final int naviIndex;
  final Function(int index) onNavi;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(children: [
      Container(
          padding: EdgeInsets.only(left: 20, right: 20, top: 20),
          decoration: BoxDecoration(
              color: isLight ? Colors.white : Colors.white12,
              borderRadius: BorderRadius.circular(20)),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                      backgroundColor: Colors.white38,
                      radius: 35,
                      backgroundImage: company.images?.firstOrNull == null
                          ? null
                          : NetworkImage('${company.images!.firstOrNull}'),
                      child: company.images?.firstOrNull == null
                          ? Icon(Icons.apartment,
                              size: 35,
                              color: isLight ? AppColors.primary : Colors.white)
                          : null),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(company.name ?? S.of(context).CompanyName,
                            style: AppFontStyle(fontSize: 16.8).getFontStyle()),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined,
                                size: 28, color: AppColors.primary),
                            Expanded(
                              child: Text(
                                  company.address.toString().replaceAll('&nbsp', ' ').replaceAll("</p>", '').replaceAll('<p>', '').replaceAll(';', '')
                                      ?? S.of(context).Address,
                                  style: AppFontStyle(
                                          color: isLight
                                              ? Colors.black
                                              : Colors.white60,
                                          fontSize: 11)
                                      .getFontStyle()),

                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                ],
              ),
              SizedBox(height: 15),
              Text(S.of(context).AboutCompanyName,
                  style:
                      AppFontStyle(fontWeight: FontWeight.w500, fontSize: 17.5)
                          .getFontStyle()),
              SizedBox(height: 5),
              Text(company.description.toString()
                  .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                  .replaceAll(';', '') ?? '',
                  style: AppFontStyle(
                          fontWeight: FontWeight.w400,
                          color: isLight ? Colors.black87 : Colors.white60,
                          fontSize: 12)
                      .getFontStyle()),
              SizedBox(height: 15),
              Row(
                children: [
                  _paddingOption(
                      onPressed: () {
                        if (naviIndex != 0) {
                          onNavi(0);
                        }
                      },
                      isPicked: naviIndex == 0,
                      text: S.of(context).CompanyProperties),
                  SizedBox(width: 35),
                  _paddingOption(
                      onPressed: () {
                        if (naviIndex != 1) {
                          onNavi(1);
                        }
                      },
                      isPicked: naviIndex == 1,
                      text: S.of(context).Agents)
                ],
              )
            ],
          ))
    ]);
  }
}

Widget _paddingOption(
    {required String text,
    required bool isPicked,
    required Function() onPressed}) {
  bool isLight =
      ThemeControllerProvider.of(App.scaffoldMessengerKey.currentContext!)
          .isLight;
  return InkWell(
    onTap: onPressed,
    child: Container(
      padding: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
          border: isPicked
              ? Border(bottom: BorderSide(width: 2, color: AppColors.primary))
              : null),
      child: Text(text,
          style: AppFontStyle(
                  color: isPicked
                      ? AppColors.primary
                      : (isLight ? Colors.black38 : Colors.white60),
                  fontSize: 12,
                  fontWeight: FontWeight.bold)
              .getFontStyle()),
    ),
  );
}
