import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_txt_field.dart';
import 'package:super_app/features/cart/presentation/controller/cart_bloc.dart';
import 'package:super_app/features/healthcare/data/models/review_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/add_rate.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../configs/app_locale.dart';
import '../../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../../core/general_widgets/g_widget_map.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../core/utils/enums.dart';
import '../../../../../generated/l10n.dart';
import '../../../../cart/presentation/screens/cart_scr.dart';
import '../../../../user/presentation/screens/login_scr.dart';
import '../../../data/models/pharmacy_model.dart';
import '../../controller/healthcare_bloc.dart';
import '../../screens/clinic_info_scr.dart';
import '../images_slider.dart';
import '../reviews_dialog.dart';

class PharmacyDetailsWidget extends StatefulWidget {
  const PharmacyDetailsWidget({super.key, required this.pharmacy});

  final PharmacyModel pharmacy;

  @override
  State<PharmacyDetailsWidget> createState() => _PharmacyDetailsWidgetState();
}

class _PharmacyDetailsWidgetState extends State<PharmacyDetailsWidget> {


  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    String dayName = "";
    final now = DateTime.now();
    dayName = DateFormat('EEEE', 'en').format(now);

    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
            height: 250,
            child: Stack(children: [
              ImagesSlider(
                images: widget.pharmacy.images,
                isPharmacy: true,
              ),/*
              Positioned(
                top: 40,
                right: langCode == "ar" ? null : 15,
                left: langCode == "ar" ? 15 : null,
                child: GestureDetector(
                  onTap: () {
                    App.userModel.token != null
                        ? Navigator.of(context)
                            .push(MaterialPageRoute(builder: (context) {
                            return CartScr();
                          }))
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
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor:
                                  AppColors.primary.withOpacity(0.2),
                              child: Image.asset(
                                ImgAsset.cartIcon,
                                color: Colors.black,
                                width: 25,
                                height: 25,
                              ),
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
              )*/
            ])),
        SizedBox(
          height: 30,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSize(
                  duration: Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: InkWell(

                    child: Text(
                      widget.pharmacy.name,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: isLight ? Colors.black : Colors.white),
                      overflow: TextOverflow.visible,
                      maxLines:  null ,
                    ),
                  ),
                ),
              ],
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child:

    Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Image.asset(
    ImgAsset.locationIcon,
    color: AppColors.primary,
    height: 24,
    width: 24,
    ),
    const SizedBox(width: 8),
    Expanded(
    child: Text(
      widget.pharmacy.address
          .toString()
          .replaceAll('&nbsp', ' ')
          .replaceAll("</p>", '')
          .replaceAll('<p>', '')
          .replaceAll('\n', ' ')
          .replaceAll(';', ''),
    style: TextStyle(
    fontSize: 12,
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
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  ImgAsset.clockImage,
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.pharmacy.workingTimes
                            .where((element) =>
                                element.day.toString().toLowerCase() ==
                                dayName.toLowerCase())
                            .toList()
                            .isEmpty
                        ? ""
                        : widget.pharmacy.workingTimes
                                    .where(
                                      (element) =>
                                          element.day
                                              .toString()
                                              .toLowerCase() ==
                                          dayName.toLowerCase(),
                                    )
                                    .toList()
                                    .first
                                    .isClosed ==
                                1
                            ? S.of(context).close
                            : S.of(context).from +
                                    """ ${firstNChars(widget.pharmacy.workingTimes.where(
                                          (element) =>
                                              element.day
                                                  .toString()
                                                  .toLowerCase() ==
                                              dayName.toLowerCase(),
                                        ).toList().first.startTime.toString(), 5)} """ +
                                    S.of(context).to +
                                    """ ${firstNChars(widget.pharmacy.workingTimes.where(
                                          (element) =>
                                              element.day
                                                  .toString()
                                                  .toLowerCase() ==
                                              dayName.toLowerCase(),
                                        ).toList().first.endTime.toString(), 5)}""" ??
                                "",
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            S.of(context).LocationOnTheMap,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: isLight ? Colors.black : Colors.white),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(height: 20),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GWidgetMap(
              latitude: double.parse(widget.pharmacy!.lat),
              longitude: double.parse(widget.pharmacy!.lng),
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
        const SizedBox(height: 6),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              S.of(context).PharmacyRate,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
              overflow: TextOverflow.ellipsis,
            )),
        const SizedBox(height: 8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Row(
                children: List.generate(
                  5,
                  (index) {
                    return Image.asset(
                      ImgAsset.star1Icon,
                      color: widget.pharmacy.avgRate == null
                          ? isLight
                              ? Colors.black.withOpacity(0.6)
                              : Colors.white.withOpacity(0.6)
                          : widget.pharmacy.avgRate['avg_rate'] >= 1 + index
                              ? null
                              : isLight
                                  ? Colors.black.withOpacity(0.6)
                                  : Colors.white.withOpacity(0.6),
                      height: 26,
                      width: 26,
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${widget.pharmacy.avgRate.toString() == "null" ? 0 : first3Chars(widget.pharmacy?.avgRate['avg_rate'].toString())} (${widget.pharmacy.reviews.length})",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: isLight
                              ? Colors.black.withOpacity(0.7)
                              : Colors.white.withOpacity(0.7)),
                      overflow: TextOverflow.ellipsis,
                    ),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return ReviewsDialog(
                              reviews: widget.pharmacy.reviews,
                              id: widget.pharmacy.id.toString(),
                              type: "widget.pharmacy",
                            );
                          },
                        );
                      },
                      child: Text(
                        S.of(context).ViewReviews,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
      ],
    );
  }
}
