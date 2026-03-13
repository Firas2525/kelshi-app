import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';

import '../../../../../configs/app_font_style.dart';
import '../../../../../generated/l10n.dart';

class ObjDWidgetReview extends StatelessWidget {
  const ObjDWidgetReview({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 15),
          Text(S.of(context).Reviews,
              style: AppFontStyle(fontSize: 14, fontWeight: FontWeight.w400)
                  .getFontStyle()),
          SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(
                border: Border.all(color: Colors.white38),
                color: isLight ? Colors.white : Colors.white12,
                borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                Review(),
                Divider(
                  color: Colors.white.withValues(alpha: 0.25),
                ),
                Review(),
                Divider(
                  color: Colors.white.withValues(alpha: 0.25),
                ),
                Review()
              ],
            ),
          ),
          SizedBox(height: 25),
          Text(S.of(context).AddYourReview,
              style: AppFontStyle(fontSize: 14, fontWeight: FontWeight.w400)
                  .getFontStyle()),
          SizedBox(height: 15),
          Container(
            height: 150,
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            decoration: BoxDecoration(
              color: isLight ? Colors.white : Colors.white12,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white24),
            ),
            child: Column(
              children: [
                Expanded(
                  child: TextField(
                    cursorColor: isLight ? Colors.black : Colors.white,
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    style: AppFontStyle(
                            fontSize: 12.8, fontWeight: FontWeight.w400)
                        .getFontStyle(),
                    decoration: InputDecoration(
                        hintText: S.of(context).WriteYourReview,
                        hintStyle: AppFontStyle(
                                color:
                                    isLight ? Colors.black54 : Colors.white54,
                                fontSize: 12.8,
                                fontWeight: FontWeight.w400)
                            .getFontStyle(),
                        border: InputBorder.none),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: GWidgetButton(
                      backgroundColor: AppColors.primary,
                      text: 'Add',
                      width: 90,
                      raduis: 25,
                      heigth: 35,
                      onPressed: () => null),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class Review extends StatelessWidget {
  const Review({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: isLight ? Colors.black26 : Colors.white,
                    radius: 20,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'User Name',
                    style:
                        AppFontStyle(fontSize: 14, fontWeight: FontWeight.w400)
                            .getFontStyle(),
                  )
                ],
              ),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16.8),
                  Icon(Icons.star, color: Colors.amber, size: 16.8),
                  Icon(Icons.star, color: Colors.amber, size: 16.8),
                  Icon(Icons.star_outline,
                      color: isLight ? Colors.black38 : Colors.white38,
                      size: 16.8),
                  SizedBox(width: 5),
                  Text(
                    '4',
                    style: TextStyle(
                        color: isLight ? Colors.black38 : Colors.white38),
                  ),
                ],
              )
            ],
          ),
          SizedBox(height: 10),
          Text(
            'Lorem Ipsum is simply dummy text of the printing and typesetting indust Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambl',
            style: TextStyle(color: isLight ? Colors.black38 : Colors.white38),
          ),
        ],
      ),
    );
  }
}
