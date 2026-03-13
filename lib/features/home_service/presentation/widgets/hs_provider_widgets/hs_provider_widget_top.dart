import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class HsProviderWidgetTop extends StatelessWidget {
  const HsProviderWidgetTop(
      {super.key, required this.pickedNaviIndex, required this.onPickedNavi});
  final int pickedNaviIndex;
  final Function(int index) onPickedNavi;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 20, right: 20, top: 25, bottom: 22),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.arrow_back,
                      color: isLight ? Colors.black : Colors.white, size: 25)),
              Text('ProClean Solutions',
                  style: AppFontStyle(fontWeight: FontWeight.w400, fontSize: 16)
                      .getFontStyle()),
              SizedBox()
            ],
          ),
        ),
        GWidgetDivider(height: 10),
        SizedBox(
          height: 10,
        ),
        CircleAvatar(
          radius: 50,
          backgroundImage: AssetImage(ImgAsset.clinicsBackground),
        ),
        SizedBox(height: 10),
        Text('ProClean Solutions',
            style: AppFontStyle(fontSize: 20, fontWeight: FontWeight.bold)
                .getFontStyle()),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _CardReview(
              text: '215',
              underText: S.of(context).Reviews,
            ),
            SizedBox(width: 15),
            _CardReview(
              text: '4.8',
              underText: S.of(context).rating,
              widget: Icon(
                Icons.star_border_outlined,
                color: Colors.orange,
                size: 16,
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              _OptionNaviWidget(
                  text: S.of(context).Services,
                  picked: pickedNaviIndex == 0,
                  onPressed: () => onPickedNavi(0)),
              _OptionNaviWidget(
                  text: S.of(context).Reviews,
                  picked: pickedNaviIndex == 1,
                  onPressed: () => onPickedNavi(1)),
              _OptionNaviWidget(
                  text: S.of(context).Description,
                  picked: pickedNaviIndex == 2,
                  onPressed: () => onPickedNavi(2)),
            ],
          ),
        )
      ],
    );
  }
}

class _OptionNaviWidget extends StatelessWidget {
  const _OptionNaviWidget(
      {required this.text, required this.picked, required this.onPressed});
  final String text;
  final bool picked;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
              border: picked
                  ? Border(
                      bottom: BorderSide(color: AppColors.primary, width: 1.5))
                  : null),
          child: Center(
            child: Text(text,
                style: AppFontStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: picked ? AppColors.primary : null)
                    .getFontStyle()),
          ),
        ),
      ),
    );
  }
}

class _CardReview extends StatelessWidget {
  const _CardReview({required this.text, required this.underText, this.widget});
  final String text;
  final String underText;
  final Widget? widget;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      width: 80,
      height: 65,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border:
              Border.all(color: isLight ? Colors.grey[200]! : Colors.white12)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(text,
                  style: AppFontStyle(fontSize: 22, fontWeight: FontWeight.w800)
                      .getFontStyle()),
              SizedBox(width: 5),
              if (widget != null) widget!
            ],
          ),
          SizedBox(height: 5),
          Opacity(
              opacity: 0.5,
              child: Text(underText,
                  style: AppFontStyle(fontSize: 12).getFontStyle()))
        ],
      ),
    );
  }
}
