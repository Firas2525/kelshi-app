import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';

import '../../app.dart';
import '../../configs/app_colors.dart';
import '../../configs/app_font_style.dart';
import '../../configs/app_locale.dart';
import '../../features/cart/presentation/controller/cart_bloc.dart';
import '../../features/cart/presentation/screens/cart_scr.dart';
import '../../features/filters/presentation/screens/filters_screen.dart';
import '../../features/user/presentation/screens/login_scr.dart';
import '../utils/assets_manager.dart';

class GWidgetAppBar extends StatelessWidget {
  const GWidgetAppBar(
      {super.key,
      required this.widget,
      this.onBack,
      this.title,
      this.isHideTitle = false,
      this.isHideDivider = false,
      this.showBackIcon = true,
        this.withSugg=false,
      this.titleWidget,
      this.isDrawer = false,
      this.onSaveFilters,
      this.scaffoldKey,
      this.onReset,
      this.objectType = ObjectType.property});

  final Widget widget;
  final String? title;
  final Widget? titleWidget;
  final bool isHideTitle;
  final bool isHideDivider;
  final bool showBackIcon;
  final Function()? onBack;
  final bool isDrawer;
  final Function(dynamic paramters)? onSaveFilters;
  final Function()? onReset;
  final GlobalKey<ScaffoldState>? scaffoldKey;
  final ObjectType? objectType;
  final bool withSugg;
  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    return Scaffold(
      key: scaffoldKey,
      drawer: isDrawer && objectType!=null
          ? SafeArea(
              child: Drawer(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
                child: FiltersScreen(
                  onSave: onSaveFilters,
                  onReset: onReset,
                  objectType: objectType!,
                ),
              ),
            )
          : null,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 20, right: 20, top: 50, bottom: 22),
            decoration: BoxDecoration(
                border: isHideDivider
                    ? null
                    : Border(
                        bottom: BorderSide(
                            color: isLight
                                ? Colors.black.withValues(alpha: 0.65)
                                : Colors.white.withValues(alpha: 0.65),
                            width: 0.5))),
            child: Row(crossAxisAlignment:withSugg? CrossAxisAlignment.start:CrossAxisAlignment.center,
              mainAxisAlignment: showBackIcon
                  ? MainAxisAlignment.spaceBetween
                  : MainAxisAlignment.center,
              children: [
                if (showBackIcon)
                  Container(margin: EdgeInsets.only(top: withSugg?15:0),
                    child: InkWell(
                      onTap: onBack ?? () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back,
                        color: ThemeControllerProvider.of(
                                    App.scaffoldMessengerKey.currentContext!)
                                .isLight
                            ? Colors.black
                            : Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                if (titleWidget != null && !isHideTitle) titleWidget!,
                if (title != null && !isHideTitle)
                  Text(title!,
                      style: AppFontStyle(
                              fontSize: 15, fontWeight: FontWeight.bold)
                          .getFontStyle()),
                SizedBox(),
                /*if (objectType == ObjectType.healthcare)
                  Container(margin: EdgeInsets.only(top: 10),
                    child: GestureDetector(
                      onTap: () {
                        App.userModel.token != null
                            ? Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) {
                                  return CartScr();
                                },
                              ))
                            : Navigator.pushNamed(context, LoginScr.route);
                      },
                      child: BlocBuilder<CartBloc, CartState>(
                        builder: (context, state) {
                          return Stack(
                            children: [
                              Container(
                                margin: EdgeInsets.only(
                                    right: langCode == "ar" ? 0 : 5,
                                    left: langCode == "ar" ? 5 : 0),
                                width: 30,
                                child: Image.asset(
                                  ImgAsset.cartIcon,
                                  color: isLight
                                      ? Colors.black.withValues(alpha: 0.5)
                                      : null,
                                  width: 34,
                                  height: 34,
                                ),
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 9,
                                  backgroundColor: AppColors.primary,
                                  child: Center(
                                    child: Text(
                                      "${state.cartContent.cartItems.length}",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 8),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          );
                        },
                      ),
                    ),
                  ),*/
              ],
            ),
          ),
          Expanded(child: widget)
        ],
      ),
    );
  }
}
