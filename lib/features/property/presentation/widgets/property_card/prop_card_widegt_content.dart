import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/network/local_shared.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class PropCardWidegtContent extends StatelessWidget {
  const PropCardWidegtContent({super.key, required this.propModel});
  final PropModel propModel;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    LocalShared.getCurrency();
    log('LOGO: ${propModel.company?.logo}');
    // final companyImage = propModel.company?.logo ??
    //     (propModel.company?.images?.isNotEmpty == true
    //         ? propModel.company!.images!.first
    //         : null);
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title with company image
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (propModel.company?.logo != null &&
                  propModel.company?.logo != 'https://dash.kelshi.com/')
                CircleAvatar(
                  backgroundImage: NetworkImage(propModel.company!.logo!),
                  // NetworkImage(companyImage),
                  radius: 20,
                )
              else
                const CircleAvatar(
                  backgroundColor: Colors.black45,
                  child: Icon(Icons.business, color: Colors.white),
                ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  propModel.name ?? S.of(context).undefined,
                  style: AppFontStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ).getFontStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),
          propModel.price == null &&
                  propModel.maxPrice == null &&
                  propModel.minPrice == null
              ? Padding(
                  padding: EdgeInsets.only(bottom: 15),
                  child: Text(S.of(context).price_not_announced,
                      style: AppFontStyle(
                              fontSize: 14,
                              color: isLight
                                  ? Colors.black.withValues(alpha: 0.5)
                                  : Colors.grey[400])
                          .getFontStyle()),
                )
              : Column(
                  children: [
                    if (propModel.priceType == 'fixed')
                      Row(children: [
                        Text(
                          propModel.price != null
                              ? "${propModel.price}"
                              : S.of(context).undefined,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary),
                        ),
                        SizedBox(width: 5),
                        Text(S.of(context).negotiable,
                            style:
                                AppFontStyle(color: Colors.green, fontSize: 12)
                                    .getFontStyle())
                      ]),
                    if (propModel.priceType == 'range')
                      Text(
                        propModel.minPrice != null || propModel.maxPrice != null
                            ? "(${propModel.minPrice}-${propModel.maxPrice})"
                            : S.of(context).undefined,
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary),
                      ),
                  ],
                ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on, size: 18, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  propModel.location ?? S.of(context).noLocation,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Area, Beds, Baths
          Row(
            children: [
              if (propModel.bedroomsCount != null)
                Row(
                  children: [
                    Image.asset(ImgAsset.bedrooms,
                        width: 18,
                        height: 18,
                        color: isLight ? Colors.black : Colors.white),
                    SizedBox(width: 4),
                    Text("${S.of(context).Bedrooms} ${propModel.bedroomsCount}",
                        style: AppFontStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ).getFontStyle())
                  ],
                ),
              SizedBox(width: 10),
              if (propModel.bathroomsCount != null)
                Row(
                  children: [
                    Image.asset(ImgAsset.bathrroms,
                        width: 18,
                        height: 18,
                        color: isLight ? Colors.black : Colors.white),
                    SizedBox(width: 4),
                    Text(
                        "${S.of(context).Bathrooms} ${propModel.bathroomsCount}",
                        style: AppFontStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ).getFontStyle())
                  ],
                ),
              if (propModel.area != null)
                Row(
                  children: [
                    SizedBox(width: 10),
                    Icon(Icons.square_foot,
                        size: 22, color: isLight ? Colors.black : Colors.white),
                    const SizedBox(width: 0),
                    Text(
                      "${propModel.area} ${S.of(context).meter}",
                      style: TextStyle(fontSize: 11),
                    ),
                  ],
                )
            ],
          ),
          // Row(
          //   children: [
          //     if (propModel.area != null)
          //       Row(
          //         children: [
          //           const Icon(Icons.square_foot, size: 18),
          //           const SizedBox(width: 4),
          //           Text("${propModel.area} ${S.of(context).meter}",
          //               style: AppFontStyle().getFontStyle()),
          //         ],
          //       ),
          //     const SizedBox(width: 16),
          //     if (propModel.bedroomsCount != null)
          //       Row(
          //         children: [
          //           Image.asset(ImgAsset.bedrooms,
          //               width: 18, height: 16, color: Colors.white),
          //           // const Icon(Icons.bed, size: 18),
          //           const SizedBox(width: 4),
          //           Text("${propModel.bedroomsCount ?? 0}",
          //               style: AppFontStyle().getFontStyle()),
          //         ],
          //       ),
          //     const SizedBox(width: 16),
          //     if (propModel.bathroomsCount != null)
          //       Row(
          //         children: [
          //           Image.asset(ImgAsset.bathrroms,
          //               width: 18, height: 16, color: Colors.white),
          //           // const Icon(Icons.bathtub, size: 18),
          //           const SizedBox(width: 4),
          //           Text("${propModel.bathroomsCount ?? 0}"),
          //         ],
          //       )
          //   ],
          // ),

          const SizedBox(height: 8),

          // CreatedAt
          if (propModel.createdAt != null)
            Text(
              "${S.of(context).PublishedAt}: ${DateFormat('yyyy/MM/dd').format(propModel.createdAt!)}",
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
        ],
      ),
    );
  }
}
