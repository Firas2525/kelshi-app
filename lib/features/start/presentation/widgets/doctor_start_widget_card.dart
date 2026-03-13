import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/salon/presentation/widgets/salon_widget_card.dart';
import 'package:super_app/features/start/presentation/widgets/property_start_card.dart';
import 'package:super_app/features/start/presentation/widgets/salon_start_widget_card.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_functions/g_fun_phone.dart';
import '../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/general_widgets/g_widget_navi_bottom.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/network/local_shared.dart';
import '../../../../core/utils/app_api.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../cars/domain/usecases/inquiry_car_uc.dart';
import '../../../cars/presentation/controller/cars_bloc.dart';
import '../../../cars/presentation/screens/cars_detail_scr.dart';
import '../../../cars/presentation/screens/cars_scr.dart';
import '../../../cars/presentation/widgets/car_widget_card.dart';
import '../../../home/domain/usecases/save_item_uc.dart';
import '../../../home/presentation/controller/home_bloc.dart';
import '../../../home/presentation/screens/home_scr.dart';
import '../../../products/presentation/screens/object_detail_screen.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_video.dart';
import '../../../profile/domain/usecases/save_leads_uc.dart';
import '../../../profile/presentation/controller/profile_bloc.dart';
import '../../../property/presentation/widgets/property_card/property_widget_card.dart';
import '../../../salon/presentation/screens/salon_detail_scr.dart';
import '../../../save/domain/usecases/save_car_uc.dart';
import '../../../save/domain/usecases/save_prop_uc.dart';
import '../../../save/presentation/controller/save_bloc.dart';
import '../../../user/presentation/screens/login_scr.dart';
import 'car_start_listing_card.dart';

class DoctorStartDetails extends StatelessWidget {
  const DoctorStartDetails(
      {super.key,
      this.fromSearch = false,
      required this.doctor,
      required this.onBook});

  final Function onBook;
  final DoctorModel doctor;
  final bool fromSearch;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    return Container(
      margin:
          fromSearch ? EdgeInsets.only(right: 0) : EdgeInsets.only(right: 10),
      width: 250,
      decoration: BoxDecoration(
        color: isLight ? Colors.white : Colors.white12,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DoctorStartTop(
            fromSearch: fromSearch,
            doctor: doctor,
          ),
          DoctorStartBottom(
            fromSearch: fromSearch,
            doctor: doctor,
            onBook: onBook,
          )
        ],
      ),
    );
  }
}

class DoctorStartBottom extends StatelessWidget {
  const DoctorStartBottom(
      {super.key,
      required this.fromSearch,
      required this.doctor,
      required this.onBook});

  final Function onBook;
  final bool fromSearch;
  final DoctorModel doctor;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    // try to get current user coords from ProfileBloc
    final profile =
        context.select((ProfileBloc bloc) => bloc.state.profileModel);
    final userLat = double.tryParse(profile.lat ?? '');
    final userLng = double.tryParse(profile.lng ?? '');
    String dayName = "";
    final now = DateTime.now();
    dayName = DateFormat('EEEE', 'en').format(now);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Body
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  doctor.name
                      .toString()
                      .replaceAll('&nbsp', ' ')
                      .replaceAll('\n', ' ')
                      .replaceAll(';', ''),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      AppFontStyle(fontWeight: FontWeight.w800).getFontStyle()),
              const SizedBox(height: 5),
              _spec(
                  Icons.location_on,
                  doctor.address
                      .toString()
                      .replaceAll('&nbsp', ' ')
                      .replaceAll('\n', ' ')
                      .replaceAll("</p>", '')
                      .replaceAll('<p>', '')
                      .replaceAll(';', '')),
              const SizedBox(height: 5),
              _spec(
                Icons.timer,
                doctor.timeInfo,
              ),
              const SizedBox(height: 5),
              _spec(Icons.social_distance_sharp, doctor.distance),
              const SizedBox(height: 5),
            ],
          ),
        ),
        const Divider(height: 1),
        const SizedBox(height: 5), // Button
        PropStartCardWidgetButtons(
            id: -1, saveLeads: false, isProp: false, phone: doctor.phone),
      ],
    );
  }
}

Widget _spec(IconData icon, String text) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 18, color: AppColors.primary),
      const SizedBox(width: 6),
      Expanded(
        child: Text(
          text
              .toString()
              .replaceAll('&nbsp', ' ')
              .replaceAll(';', '')
              .replaceAll('\n', ' '),
          style: AppFontStyle().getFontStyle(),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}

class DoctorStartTop extends StatefulWidget {
  const DoctorStartTop(
      {super.key, required this.fromSearch, required this.doctor});

  final bool fromSearch;

  final DoctorModel doctor;

  @override
  State<DoctorStartTop> createState() => _DoctorStartTopState();
}

class _DoctorStartTopState extends State<DoctorStartTop> {
  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Stack(
      children: [
        ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: SizedBox(
                height: 140,
                width: double.infinity,
                child: widget.doctor.image != null
                    ? NetworkImageWithFallback(
                        imageUrl: widget.doctor.image ?? "",
                        fit: BoxFit.cover,
                        width: double.infinity,
                        defaultImg: ImgAsset.healthcareDefaultImage,
                      )
                    : const NetworkImageWithFallback(
                        imageUrl: "",
                        defaultImg: ImgAsset.healthcareDefaultImage,
                      ))),
        Positioned(
            top: 8,
            right: 8,
            child: BlocBuilder<HomeBloc, HomeState>(
              buildWhen: (previous, current) =>
                  previous?.savePropRequestState !=
                  current.savePropRequestState,
              builder: (context, state) {
                return Padding(
                  padding: EdgeInsets.all(10),
                  child: InkWell(
                    onTap: () {
                      App.userModel.token != null
                          ? context.read<HomeBloc>().add(SaveItemEvent(
                              saveItemParameters: SaveItemParameters(
                                  isCategory: false,
                                  isDoctor: true,
                                  propertyID: widget.doctor!.id)))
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
                        child: widget.doctor.type == "doctor"
                            ? widget.doctor!.id == state.savePropID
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
                                    color: state.doctorSaveList
                                            .map((e) => e.id ?? 0)
                                            .toList()
                                            .contains(widget.doctor!.id)
                                        ? AppColors.primary
                                        : Colors.black,
                                  )
                            : widget.doctor!.id == state.savePropID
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
                                    color: state.nurseSaveList
                                            .map((e) => e.id ?? 0)
                                            .toList()
                                            .contains(widget.doctor!.id)
                                        ? AppColors.primary
                                        : Colors.black,
                                  )),
                  ),
                );
              },
            ))
      ],
    );
  }
}
