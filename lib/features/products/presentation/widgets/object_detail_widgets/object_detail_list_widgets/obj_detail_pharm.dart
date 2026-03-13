import 'package:flutter/material.dart';

import '../../../../../../configs/app_colors.dart';
import '../../../../../../configs/app_font_style.dart';
import '../../../../../../core/utils/assets_manager.dart';

import '../../../../../../generated/l10n.dart';
import '../../product_card_widget.dart';

class ObjDetailPharm extends StatelessWidget {
  const ObjDetailPharm({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        SizedBox(height: 25),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 5),
          decoration: BoxDecoration(
              color: isLight ? Colors.white : null,
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white24)),
          child: Row(
            children: [
              Image.asset(ImgAsset.searchIcon,
                  color: isLight ? Colors.grey : Colors.white,
                  width: 28,
                  height: 28),
              SizedBox(width: 10),
              Expanded(
                  child: TextField(
                cursorColor: isLight ? Colors.black : Colors.white,
                style: AppFontStyle(fontSize: 12, fontWeight: FontWeight.w500)
                    .getFontStyle(),
                decoration: InputDecoration(
                    hintText: S.of(context).SearchForTheProduct,
                    hintStyle: AppFontStyle(
                            color: isLight ? Colors.black38 : Colors.white54,
                            fontSize: 12,
                            fontWeight: FontWeight.w500)
                        .getFontStyle(),
                    border: InputBorder.none),
              ))
            ],
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(S.of(context).CosmeticProducts,
                style: AppFontStyle(fontSize: 14, fontWeight: FontWeight.w400)
                    .getFontStyle()),
            Row(
              children: [
                Text(S.of(context).SeeAll,
                    style: AppFontStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w400)
                        .getFontStyle()),
                Icon(Icons.arrow_forward, color: AppColors.primary, size: 14)
              ],
            )
          ],
        ),
        SizedBox(height: 15),
        SizedBox(
          height: 180,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return ProductCardWidget(
                  onPress: () async {
                    // await Navigator.pushNamed(context, ObjectDetailScreen.route,
                    //     arguments: ObjectDetailArgu(
                    //             images: List.generate(
                    //                 4, (index) => ImgAsset.apiPropProduct),
                    //             objectType: ObjectType.property,
                    //             title:
                    //                 'The Name Of The Prodict Is Written Here')
                    //         .toArgu());
                  },
                );
              }),
        ),
        SizedBox(height: 20),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     Text('Cosmetic Products',
        //         style: AppFontStyle(fontSize: 14, fontWeight: FontWeight.w400)
        //             .getFontStyle()),
        //     Row(
        //       children: [
        //         Text('See all',
        //             style: AppFontStyle(
        //                     color: AppColors.primary,
        //                     fontSize: 12,
        //                     fontWeight: FontWeight.w400)
        //                 .getFontStyle()),
        //         Icon(Icons.arrow_forward, color: AppColors.primary, size: 14)
        //       ],
        //     )
        //   ],
        // ),
        // SizedBox(height: 15),
        // SizedBox(
        //   height: 180,
        //   child: ListView.builder(
        //       scrollDirection: Axis.horizontal,
        //       itemBuilder: (context, index) {
        //         return ProductCardWidget(
        //           onPress: () => null,
        //         );
        //       }),
        // ),
        // SizedBox(height: 15),
        // Divider(
        //   color: Colors.white.withValues(alpha: 0.25),
        // ),
        // ObjDWidgetReview(),
        // ObjDWidgetBottomBtns(
        //   btn1Text: 'Agent Name',
        //   onPress1: () {},
        // )
      ],
    );
  }
}
