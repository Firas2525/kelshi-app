import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/start/presentation/widgets/property_start_card.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_functions/g_fun_phone.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/app_api.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../profile/domain/usecases/save_leads_uc.dart';
import '../../../profile/presentation/controller/profile_bloc.dart';
import '../../../salon/presentation/screens/salon_detail_scr.dart';
import '../../../save/domain/usecases/save_salon_uc.dart';
import '../../../save/presentation/controller/save_bloc.dart';
import '../../../user/presentation/screens/login_scr.dart';

class SalonStartWidgetCard extends StatefulWidget {
  final SalonModel salon;

  const SalonStartWidgetCard({super.key, required this.salon});

  @override
  State<SalonStartWidgetCard> createState() => _SalonStartWidgetCardState();
}

class _SalonStartWidgetCardState extends State<SalonStartWidgetCard> {
  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GestureDetector(
      onTap: () async {
        await Navigator.pushNamed(context, SalonDetailScr.route,
            arguments: SalonDetailArgu(salon: widget.salon).toArgu());
      },
      child: Container(
        padding: const EdgeInsets.only(bottom: 10),
        margin: const EdgeInsets.all(12),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: isLight ? Colors.white : Colors.white12,
          elevation: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SalonStartCardWidgetImages(salon: widget.salon),
              SalonStartCardWidgetContent(salon: widget.salon),
              const Divider(height: 1),
              if (widget.salon.phone != null && widget.salon.phone!.isNotEmpty)
                Expanded(
                  child: PropStartCardWidgetButtons(
                    phone: widget.salon.phone!,
                    id: widget.salon.id ?? -1,
                    saveLeads: false,
                    /*onBook: () {
                      Navigator.pushNamed(context, SalonDetailScr.route,
                          arguments:
                              SalonDetailArgu(salon: widget.salon).toArgu());
                    },*/
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class SalonStartCardWidgetImages extends StatefulWidget {
  final SalonModel salon;

  const SalonStartCardWidgetImages({super.key, required this.salon});

  @override
  State<SalonStartCardWidgetImages> createState() =>
      _SalonStartCardWidgetImagesState();
}

class _SalonStartCardWidgetImagesState
    extends State<SalonStartCardWidgetImages> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final images = widget.salon.images ?? [];
    final totalImages = images.length;

    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: SizedBox(
            height: 140,
            width: double.infinity,
            child: totalImages > 0
                ? PageView.builder(
                    controller: _pageController,
                    itemCount: totalImages,
                    onPageChanged: (index) {},
                    itemBuilder: (context, index) {
                      return NetworkImageWithFallback(
                        imageUrl: images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        defaultImg: ImgAsset.salonDefaultImage,
                      );
                    },
                  )
                : Image.asset(
                    ImgAsset.apiSalonsProduct,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
          ),
        ),

        Align(
            alignment: Alignment.topRight,
            child: StartSalonWidgetSaveIcon(id: widget.salon.id ?? -1))
        // Image count badge
        /* if (totalImages > 0)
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
                "${_currentIndex + 1} / $totalImages",
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),*/
      ],
    );
  }
}

class SalonStartCardWidgetContent extends StatelessWidget {
  final SalonModel salon;

  const SalonStartCardWidgetContent({super.key, required this.salon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            salon.name != null
                ? salon.name
                    .toString()
                    .replaceAll('&nbsp', ' ')
                    .replaceAll('\n', ' ')
                    .replaceAll(';', '')
                : S.of(context).undefined,
            style: AppFontStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ).getFontStyle(),
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 5),

          if (salon.city?.name != null)
            Row(
              children: [
                const Icon(Icons.location_city,
                    size: 16, color: AppColors.primary),
                const SizedBox(width: 4),
                Text(
                  salon.city!.name!
                      .replaceAll('&nbsp', ' ')
                      .replaceAll(';', '')
                      .replaceAll('\n', ' '),
                  style: AppFontStyle(fontSize: 12, color: Colors.grey)
                      .getFontStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),

          const SizedBox(height: 5),

          if (salon.address != null)
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    salon.address!
                        .replaceAll('&nbsp', ' ')
                        .replaceAll(';', '')
                        .replaceAll('\n', ' '),
                    style: AppFontStyle(fontSize: 12, color: Colors.grey)
                        .getFontStyle(),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

          /* if (salon.description != null)
            Text(
              salon.description!,
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          if (salon.timeInfo != null)
            Text(
              salon.timeInfo!,
              style: const TextStyle(fontSize: 14),
            ),*/

          const SizedBox(height: 5),
          /*GWidgetButton(
            width: 150,
            padding: 0,
            fontSize: 16,
            backgroundColor: Colors.transparent,
            text: S.of(context).BookNow,
            colorText: AppColors.primary,
            border: Border.all(color: AppColors.primary),
            onPressed: () async {

            },
          )*/
          // Wrap(
          //   spacing: 8,
          //   children: [
          //     if (salon.homeVisit == true)
          //       Chip(
          //         label: const Text("Home Visit"),
          //         avatar: const Icon(Icons.home, size: 16),
          //       ),
          //     if (salon.callBooking == true)
          //       Chip(
          //         label: const Text("Call Booking"),
          //         avatar: const Icon(Icons.call, size: 16),
          //       ),
          //   ],
          // ),
        ],
      ),
    );
  }
}


class StartSalonWidgetSaveIcon extends StatelessWidget {
  const StartSalonWidgetSaveIcon({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return BlocBuilder<SaveBloc, SaveState>(
      buildWhen: (previous, current) =>
          previous.saveSalonRequestState != current.saveSalonRequestState,
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(10),
          child: InkWell(
              onTap: () {
                App.userModel.token != null
                    ?  context.read<SaveBloc>().add(SaveSalonEvent(
                    saveSalonParameters: SaveSalonParameters(salonID: id)))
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
                  child: id == state.saveSalonID
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: GWidgetLoadingCircle(
                                strokeWidth: 3, color: AppColors.primary),
                          ))
                      : Icon(
                          Icons.bookmark_add_outlined,
                          size: 18,
                          color: state.salonSaveList
                                  .map((e) => e.id ?? 0)
                                  .toList()
                                  .contains(id)
                              ? AppColors.primary
                              : Colors.black,
                        ))),
        );
      },
    );
  }
}
