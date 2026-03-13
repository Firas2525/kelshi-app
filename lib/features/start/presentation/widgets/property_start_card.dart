import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/presentation/screens/clinic_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/widgets/clinics_widgets/clinic_details.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/salon/presentation/widgets/salon_widget_card.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../configs/app_locale.dart';
import '../../../../core/general_functions/g_fun_phone.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/general_widgets/g_widget_navi_bottom.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/network/local_shared.dart';
import '../../../../core/utils/app_api.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../cars/presentation/screens/cars_scr.dart';
import '../../../cars/presentation/widgets/car_widget_card.dart';
import '../../../healthcare/data/models/clinic_model.dart';
import '../../../home/presentation/screens/home_scr.dart';
import '../../../products/presentation/screens/object_detail_screen.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_video.dart';
import '../../../profile/domain/usecases/save_leads_uc.dart';
import '../../../profile/presentation/controller/profile_bloc.dart';
import '../../../property/presentation/widgets/property_card/property_widget_card.dart';
import '../../../save/domain/usecases/save_prop_uc.dart';
import '../../../save/presentation/controller/save_bloc.dart';
import '../../../user/presentation/screens/login_scr.dart';

class PropertyStartCard extends StatefulWidget {
  final PropModel prop;

  const PropertyStartCard({super.key, required this.prop});

  @override
  State<PropertyStartCard> createState() => _PropertyStartCardState();
}

class _PropertyStartCardState extends State<PropertyStartCard> {
  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, ObjectDetailScreen.route,
            arguments: ObjectDetailArgu(
                    id: widget.prop.id ?? -1, objectType: ObjectType.property)
                .toArgu());
      },
      child: Container(
        padding: EdgeInsets.only(bottom: 10),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.all(12),
          color: isLight ? Colors.white : Colors.white12,
          elevation: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PropStartCardWidgetImages(propModel: widget.prop),
              PropStartCardWidegtContent(propModel: widget.prop),
              const Divider(height: 1),
              if (widget.prop.company?.phone != null)
                Expanded(
                  child: PropStartCardWidgetButtons(
                    phone: widget.prop.company!.phone!,
                    id: widget.prop.id ?? -1,
                    isProp: true,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class PropStartCardWidgetImages extends StatefulWidget {
  const PropStartCardWidgetImages({super.key, required this.propModel});
  final PropModel propModel;

  @override
  State<PropStartCardWidgetImages> createState() =>
      _PropStartCardWidgetImagesState();
}

class _PropStartCardWidgetImagesState extends State<PropStartCardWidgetImages> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  final List<_Media> mediaList = [];

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    mediaList.clear();
    mediaList.addAll(
        widget.propModel.images?.map((e) => _Media(imgUrl: e)).toList() ?? []);
    mediaList.addAll(
        widget.propModel.videos?.map((e) => _Media(videoUrl: e)).toList() ??
            []);

    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: SizedBox(
            height: 140,
            width: double.infinity,
            child: mediaList.isNotEmpty
                ? PageView.builder(
                    controller: _pageController,
                    itemCount: mediaList.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return mediaList[index].videoUrl != null
                          ? ObjDWidgetVideo(url: mediaList[index].videoUrl!)
                          : NetworkImageWithFallback(
                              imageUrl: mediaList[index].imgUrl!,
                              fit: BoxFit.cover,
                              width: double.infinity,

                        defaultImg: ImgAsset.propertiesDefaultImage,
                            );
                    },
                  )
                : Container(child: NetworkImageWithFallback(imageUrl: "",
              defaultImg: ImgAsset.propertiesDefaultImage,)),
          ),
        ),

        Positioned(
          bottom: 8,
          left: 4,
          child: Container(
            margin: EdgeInsets.only(left: 20),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColors.primary),
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: widget.propModel.price == null &&
                    widget.propModel.maxPrice == null &&
                    widget.propModel.minPrice == null
                ? Padding(
                    padding: EdgeInsets.only(bottom: 5),
                    child: Text(S.of(context).price_not_announced,
                        style: AppFontStyle(
                                fontSize: 14,
                                color: isLight
                                    ? Colors.black.withValues(alpha: 0.5)
                                    : Colors.white)
                            .getFontStyle()),
                  )
                : Column(
                    children: [
                      if (widget.propModel.priceType == 'fixed')
                        Row(children: [
                          Text(
                            widget.propModel.price != null
                                ? "${widget.propModel.price}"
                                : S.of(context).undefined,
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                          SizedBox(width: 5),
                          Text(S.of(context).negotiable,
                              style: AppFontStyle(
                                      color: Colors.white, fontSize: 12)
                                  .getFontStyle())
                        ]),
                      if (widget.propModel.priceType == 'range')
                        Text(
                          widget.propModel.minPrice != null ||
                                  widget.propModel.maxPrice != null
                              ? "(${widget.propModel.minPrice}-${widget.propModel.maxPrice})"
                              : S.of(context).undefined,
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary),
                        ),
                    ],
                  ),
          ),
        ),
        // Image count card
        /*if (mediaList.isNotEmpty )
          Positioned(
            bottom: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "${_currentIndex + 1} / ${mediaList.length}",
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),*/

          Positioned(
              top: 8,
              right: 8,
              child: BlocBuilder<SaveBloc, SaveState>(
                buildWhen: (previous, current) =>
                    previous.savePropRequestState !=
                    current.savePropRequestState,
                builder: (context, state) {
                  return Padding(
                    padding: EdgeInsets.all(10),
                    child: InkWell(
                      onTap: () {
                        App.userModel.token != null
                            ? context.read<SaveBloc>().add(SavePropEvent(
                            savePropParameters: SavePropParameters(
                                propID: widget.propModel.id!)))
                            : Navigator.pushNamed(context, LoginScr.route);

                      },
                      child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.8),
                                Colors.white.withOpacity(0.9),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          width: 30,
                          height: 30,
                          child: widget.propModel.id == state.savePropID
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: GWidgetLoadingCircle(
                                        strokeWidth: 3,
                                        color: AppColors.primary),
                                  ))
                              : Icon(
                                  Icons.bookmark_add_outlined,
                                  size: 18,
                                  color: state.propSaveList
                                          .map((e) => e.id ?? 0)
                                          .toList()
                                          .contains(widget.propModel.id)
                                      ? AppColors.primary
                                      : Colors.black,
                                )), /*
                      CircleAvatar(
                        radius: 19,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: state.propSaveList
                              .map((e) => e.id ?? 0)
                              .toList()
                              .contains(widget.propModel.id)
                              ? Colors.orange
                              : Theme.of(context).scaffoldBackgroundColor,
                          child: widget.propModel.id == state.savePropID
                              ? SizedBox(
                              width: 20,
                              height: 20,
                              child: GWidgetLoadingCircle(
                                color:
                                isLight ? Colors.black : Colors.white,
                              ))
                              : Icon(
                            Icons.bookmark_add_outlined,
                            color: isLight ? Colors.black : Colors.white,
                          ),
                        ),
                      ),*/
                    ),
                  );
                },
              )),
      ],
    );
  }
}

class _Media {
  final String? videoUrl;
  final String? imgUrl;

  _Media({this.videoUrl, this.imgUrl});
}

class PropStartCardWidegtContent extends StatelessWidget {
  const PropStartCardWidegtContent({super.key, required this.propModel});
  final PropModel propModel;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    LocalShared.getCurrency();
    final companyImage = propModel.company?.logo ??
        (propModel.company?.images?.isNotEmpty == true
            ? propModel.company!.images!.first
            : null);
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title with company image
          Text(
            propModel.name
                    .toString()
                    .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                    .replaceAll(';', '') ??
                S.of(context).undefined,
            style: AppFontStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ).getFontStyle(),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              const Icon(Icons.location_on, size: 18, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  propModel.location != null
                      ? propModel.location
                          .toString()
                          .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                          .replaceAll(';', '')
                      : S.of(context).noLocation,
                  style: AppFontStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ).getFontStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          // Area, Beds, Baths
          Row(
            children: [
              if (propModel.bathroomsCount != null)
                Row(
                  children: [
                    Icon(Icons.bathtub, color: AppColors.primary, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      "${propModel.bathroomsCount ?? 0}",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              const SizedBox(width: 16),
              if (propModel.bedroomsCount != null)
                Row(
                  children: [
                    const Icon(Icons.bed, color: Colors.blue, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      "${propModel.bedroomsCount ?? 0}",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              const SizedBox(width: 16),
              if (propModel.area != null)
                Row(
                  children: [
                    const Icon(Icons.square_foot, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      "${propModel.area} ${S.of(context).meter}",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
            ],
          ),

          const SizedBox(height: 8),

          // CreatedAt
          if (propModel.createdAt != null)
            Text(
              "${S.of(context).PublishedAt}: ${DateFormat('yyyy/MM/dd').format(propModel.createdAt!)}",
              style: AppFontStyle(
                fontSize: 11,
                color: Colors.grey,
              ).getFontStyle(),
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );
  }
}

class PropStartCardWidgetButtons extends StatelessWidget {
  const PropStartCardWidgetButtons(
      {super.key,
      required this.phone,
      this.height,
      required this.id,
      this.saveLeads = true,
      this.isProp = false,
      this.onPhone,
      this.onBook});
  final String phone;
  final int id;
  final bool saveLeads;
  final double? height;
  final bool isProp;
  final Function()? onPhone;
  final Function()? onBook;

  @override
  Widget build(BuildContext context) {
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;

    return onBook == null
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        if (saveLeads && isProp) {
                          if (App.userModel.token != null) {
                            context.read<ProfileBloc>().add(SaveLeadsEvent(
                                saveLeadsParameters:
                                    SaveLeadsParameters(propertyID: id)));
                          }
                        }
                        if (onPhone != null) {
                          onPhone!();
                        }
                        await GFunPhone(phoneNumber: phone).openWhatsApp(
                            message: isProp
                                ? '${S.of(context).whastapp_message}\n\n${AppApi.baseWebSiteUrl}/singleproperty/$id'
                                : " ");
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(ImgAsset.whatsapp, width: 24),
                            SizedBox(
                              width: 5,
                            ),
                            Text(S.of(context).whatsapp,
                                style: AppFontStyle(
                                        color: Colors.white,
                                        fontSize: langCode == 'ar' ? 12 : 12)
                                    .getFontStyle()),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        if (saveLeads && isProp) {
                          if (App.userModel.token != null) {
                            context.read<ProfileBloc>().add(SaveLeadsEvent(
                                saveLeadsParameters:
                                    SaveLeadsParameters(propertyID: id)));
                          }
                        }
                        if (onPhone != null) {
                          onPhone!();
                        }
                        await GFunPhone(phoneNumber: phone).makePhoneCall();
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.phone, size: 16, color: Colors.white),
                            SizedBox(
                              width: 5,
                            ),
                            Text(S.of(context).call,
                                style: AppFontStyle(
                                        color: Colors.white, fontSize: 12)
                                    .getFontStyle()),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        if (saveLeads) {
                          if (App.userModel.token != null) {
                            context.read<ProfileBloc>().add(SaveLeadsEvent(
                                saveLeadsParameters:
                                    SaveLeadsParameters(propertyID: id)));
                          }
                        }
                        if (onPhone != null) {
                          onPhone!();
                        }
                        await GFunPhone(phoneNumber: phone).makePhoneCall();
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.phone, size: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        if (saveLeads && isProp) {

                          if (App.userModel.token != null) {
                            context.read<ProfileBloc>().add(SaveLeadsEvent(
                                saveLeadsParameters:
                                    SaveLeadsParameters(propertyID: id)));
                          }
                        }
                        if (onPhone != null) {
                          onPhone!();
                        }
                        await GFunPhone(phoneNumber: phone).openWhatsApp(
                            message: isProp
                                ? '${S.of(context).whastapp_message}\n\n${AppApi.baseWebSiteUrl}/singleproperty/$id'
                                : " ");
                      },
                      child: Container(
                        padding: EdgeInsets.all(5),
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Container(
                                height: 10,
                                width: 10,
                                child:
                                    Image.asset(ImgAsset.whatsapp, width: 10))),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: height,
                    child: InkWell(
                      onTap: () async {
                        onBook!();
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            S.of(context).BookNow,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}
