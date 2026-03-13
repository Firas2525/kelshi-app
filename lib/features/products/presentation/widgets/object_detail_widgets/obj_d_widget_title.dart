import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_divider.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_expandable_text.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class ObjDWidgetTitle extends StatelessWidget {
  const ObjDWidgetTitle(
      {super.key,
      required this.title,
      required this.location,
      this.bedrooms,
      this.bathrooms,
      this.km,
      this.doctorDescription,
      this.condition,
      this.doctorCover,
      this.timeInfo,
      required this.onCurrencyChanged,
      this.price,
      this.area,
      this.onClickLocation,
      this.priceType,
      this.minPrice,
      this.maxPrice});
  final String title;
  final String? condition;
  final String location;
  final String? timeInfo;
  final int? bedrooms;
  final int? bathrooms;
  final String? area;
  final String? doctorDescription;
  final String? doctorCover;
  final double? km;
  final String? price;
  final String? priceType;
  final String? minPrice;
  final String? maxPrice;
  final Function() onCurrencyChanged;
  final Function()? onClickLocation;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        price == null && maxPrice == null && minPrice == null
            ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                    padding: EdgeInsets.only(bottom: 15),
                    child: Text(S.of(context).price_not_announced,
                        style: AppFontStyle(
                                fontSize: 14,
                                color: isLight
                                    ? Colors.black.withValues(alpha: 0.5)
                                    : Colors.grey[400])
                            .getFontStyle()),
                  ),
                if(condition!=null)Text(condition??"",
                    style: AppFontStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary)
                        .getFontStyle()),
              ],
            )
            : Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                    children: [
                      if (priceType == 'fixed' || priceType == null)
                        Row(children: [
                          Text(
                            price != null ? "$price" : S.of(context).undefined,
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary),
                          ),
                          SizedBox(width: 5),
                          if (priceType == 'fixed')
                            Text(S.of(context).negotiable,
                                style:
                                    AppFontStyle(color: Colors.green, fontSize: 12)
                                        .getFontStyle())
                        ]),
                      if (priceType == 'range')
                        Text(
                          minPrice != null || maxPrice != null
                              ? "($minPrice-$maxPrice)"
                              : S.of(context).undefined,
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary),
                        ),
                    ],
                  ),
                if(condition!=null)Text(condition??"",
                    style: AppFontStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary)
                        .getFontStyle()),
              ],
            ),
        // if (price != null)
        //   Row(
        //     crossAxisAlignment: CrossAxisAlignment.start,
        //     children: [
        //       Expanded(
        //           child: Text(
        //               '${LocalShared.getCurrency()?.symbol ?? '\$'} $price',
        //               maxLines: 1,
        //               overflow: TextOverflow.clip,
        //               style: AppFontStyle(
        //                       color: AppColors.primary,
        //                       fontSize: 22,
        //                       fontWeight: FontWeight.bold)
        //                   .getFontStyle())),
        //       // Expanded(child: GWidgetDropCur(onChanged: onCurrencyChanged)),
        //     ],
        //   ),
        doctorCover != null || doctorDescription != null
            ? Row(
                children: [
                  CircleAvatar(
                    backgroundColor: isLight ? Colors.black38 : Colors.white,
                    radius: 35,
                    backgroundImage:
                        doctorCover != null ? NetworkImage(doctorCover!) : null,
                    child: doctorCover == null
                        ? Icon(
                            Icons.person,
                            size: 26,
                          )
                        : null,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ExpandableText(
                            text: title,
                            collapsedMaxLines: 1,
                            style: AppFontStyle(
                                    fontSize: 16, fontWeight: FontWeight.w400)
                                .getFontStyle(),
                            linkStyle: AppFontStyle(
                                    fontSize: 12, fontWeight: FontWeight.w400)
                                .getFontStyle()),
                        Text(doctorDescription ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.clip,
                            style: AppFontStyle(
                                    color: isLight
                                        ? Colors.black38
                                        : Colors.white38,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400)
                                .getFontStyle())
                      ],
                    ),
                  )
                ],
              )
            : ExpandableText(
                text: title,
                collapsedMaxLines: 1,
                style: AppFontStyle(fontSize: 16, fontWeight: FontWeight.w400)
                    .getFontStyle(),
                linkStyle:
                    AppFontStyle(fontSize: 12, fontWeight: FontWeight.w400)
                        .getFontStyle()),
        SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: InkWell(
                onTap: onClickLocation,
                child:

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Icon(
                  Icons.location_on_outlined,
                  color: AppColors.primary,
                  size: 24,
                ),
                    Expanded(
                      child: Text(
                        location.isEmpty
                            ? S.of(context).noLocation
                            : location,
                        style: TextStyle(
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.primary,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primary,
                        ),
                        softWrap: true,
                        maxLines: null, // يسمح بعدد غير محدود من الأسطر
                      ),
                    ),
                  ],
                )

              ),
            ),
            if (km != null)
              Text(
                "${S.of(context).AwayFromYou} $km ${S.of(context).km}",
                style: TextStyle(
                    color: isLight ? Colors.black54 : Colors.white54,
                    fontSize: 10),
              ),
          ],
        ),
        SizedBox(height: 8),
        if (timeInfo != null) LocationWidget(timeInfo: timeInfo!),
        if (bedrooms != null || bathrooms != null)
          Row(
            children: [
              if (bedrooms != null)
                Row(
                  children: [
                    Image.asset(ImgAsset.bedrooms, width: 18, height: 18),
                    SizedBox(width: 4),
                    Text("${S.of(context).Bedrooms} $bedrooms",
                        style: AppFontStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primary)
                            .getFontStyle())
                  ],
                ),
              SizedBox(width: 10),
              if (bathrooms != null)
                Row(
                  children: [
                    Image.asset(ImgAsset.bathrroms, width: 18, height: 18),
                    SizedBox(width: 4),
                    Text("${S.of(context).Bathrooms} $bathrooms",
                        style: AppFontStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primary)
                            .getFontStyle())
                  ],
                ),
              if (area != null)
                Row(
                  children: [
                    SizedBox(width: 10),
                    const Icon(Icons.square_foot,
                        size: 22, color: AppColors.primary),
                    const SizedBox(width: 0),
                    Text(
                      "$area ${S.of(context).meter}",
                      style: TextStyle(color: AppColors.primary, fontSize: 11),
                    ),
                  ],
                )
            ],
          ),
        SizedBox(height: 8),
        GWidgetDivider()
      ],
    );
  }
}

class LocationWidget extends StatelessWidget {
  const LocationWidget({super.key, required this.timeInfo, this.size});
  final String timeInfo;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.watch_later_outlined,
          color: AppColors.primary,
          size: size,
        ),
        SizedBox(width: 5),
        Text(timeInfo,
            style: AppFontStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primary)
                .getFontStyle())
      ],
    );
  }
}
