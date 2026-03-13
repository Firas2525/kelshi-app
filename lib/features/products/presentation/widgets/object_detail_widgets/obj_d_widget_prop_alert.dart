import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:super_app/configs/app_colors.dart';

import '../../../../../configs/app_font_style.dart';
import '../../../../../generated/l10n.dart';

class ObjDWidgetPropAlert extends StatelessWidget {
  const ObjDWidgetPropAlert({super.key, required this.phoneNumber});
  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            SizedBox(),
            Text(
              S.of(context).ContactPropertyOwner,
              style: AppFontStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 15)
                  .getFontStyle(),
            ),
            InkWell(
              onTap: () => Navigator.pop(context),
              child: Icon(Icons.close, color: Colors.black, size: 16.5),
            )
          ],
        ),
        SizedBox(height: 10),
        Divider(
          color: Colors.white,
        ),
        SizedBox(height: 10),
        Text(
          S.of(context).ContactPropertyOwner,
          style: AppFontStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 15)
              .getFontStyle(),
        ),
        SizedBox(height: 25),
        PhoneWidget(phoneNumber: phoneNumber)
      ],
    );
  }
}

class PhoneWidget extends StatelessWidget {
  const PhoneWidget({super.key, required this.phoneNumber});
  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.primary,
              radius: 26,
              child: Icon(
                Icons.phone,
                color: Colors.white,
                size: 20,
              ),
            ),
            SizedBox(width: 10),
            Text(phoneNumber,
                style: AppFontStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 15)
                    .getFontStyle())
          ],
        ),
        InkWell(
            onTap: () async {
              await Clipboard.setData(ClipboardData(text: phoneNumber));
            },
            child: Icon(Icons.copy, color: AppColors.primary, size: 15))
      ],
    );
  }
}
