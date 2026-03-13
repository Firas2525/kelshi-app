import 'package:flutter/material.dart';
import 'package:super_app/app.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../user/presentation/screens/login_scr.dart';
import '../../data/models/salon_model/salon_model.dart';
import '../screens/salon_detail_scr.dart';
import 'salon_widget_save_icon.dart';

class SalonWidgetCard extends StatefulWidget {
  final SalonModel salon;

  const SalonWidgetCard({super.key, required this.salon});

  @override
  State<SalonWidgetCard> createState() => _SalonWidgetCardState();
}

class _SalonWidgetCardState extends State<SalonWidgetCard> {
  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: () async {
        await Navigator.pushNamed(context, SalonDetailScr.route,
            arguments: SalonDetailArgu(salon: widget.salon).toArgu());
      },
      child: Container(
        padding: const EdgeInsets.only(bottom: 10),
        margin: const EdgeInsets.all(10),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.all(12),
          color: isLight ? Colors.white : Colors.white12,
          elevation: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SalonCardWidgetImages(salon: widget.salon),
              SalonCardWidgetContent(salon: widget.salon),
              const Divider(height: 1),
              if (widget.salon.phone != null && widget.salon.phone!.isNotEmpty)
                GWidgetCallButtons(
                  phone: widget.salon.phone ?? '',
                  isProp: false,
                  id: -1,
                  saveLeads: false,
                  onBook: () async {
                    if (App.userModel.token == null) {
                      Navigator.pushNamed(context, LoginScr.route);
                      return;
                    } else {
                      await Navigator.pushNamed(context, SalonDetailScr.route,
                          arguments:
                              SalonDetailArgu(salon: widget.salon).toArgu());
                    }
                  },
                )
              // Padding(
              //   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              //   child: GWidgetBookButtons(
              //     height: 40,
              //     onBook: () async {
              //       await Navigator.pushNamed(context, SalonDetailScr.route,
              //           arguments:
              //               SalonDetailArgu(salon: widget.salon).toArgu());
              //     },
              //     onPhone: () async {
              //       await GFunPhone(phoneNumber: widget.salon.phone!)
              //           .makePhoneCall();
              //     },
              //     onWhatsApp: () async {
              //       await GFunPhone(phoneNumber: widget.salon.phone!)
              //           .openWhatsApp();
              //     },
              //   ),
              // )
              // PropCardWidgetButtons(
              //     phone: widget.salon.phone!,
              //     id: widget.salon.id ?? -1,
              //     saveLeads: false),
            ],
          ),
        ),
      ),
    );
  }
}

class SalonCardWidgetImages extends StatefulWidget {
  final SalonModel salon;
  const SalonCardWidgetImages({super.key, required this.salon});

  @override
  State<SalonCardWidgetImages> createState() => _SalonCardWidgetImagesState();
}

class _SalonCardWidgetImagesState extends State<SalonCardWidgetImages> {
  int _currentIndex = 0;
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
            height: 200,
            width: double.infinity,
            child: totalImages > 0
                ? PageView.builder(
                    controller: _pageController,
                    itemCount: totalImages,
                    onPageChanged: (index) {
                      setState(() => _currentIndex = index);
                    },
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

        // Image count badge
        if (totalImages > 0)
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
          ),

        if (App.userModel.token != null)
          Align(
              alignment: Alignment.topRight,
              child: SalonWidgetSaveIcon(id: widget.salon.id ?? -1))
      ],
    );
  }
}

class SalonCardWidgetContent extends StatelessWidget {
  final SalonModel salon;
  const SalonCardWidgetContent({super.key, required this.salon});

  @override
  Widget build(BuildContext context) {
    // WorkingTimeModel? timeInfo = salon.workingTimes
    //     ?.where((element) =>
    //         element.day == DateFormat('EEEE').format(DateTime.now()))
    //     .firstOrNull;
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Logo + Name + City
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (salon.logo != null && salon.logo!.isNotEmpty)
                CircleAvatar(
                  backgroundColor: Colors.white,
                  backgroundImage: NetworkImage(salon.logo!),
                  radius: 20,
                )
              else
                const CircleAvatar(
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.store, color: Colors.white),
                ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  salon.name ?? S.of(context).undefined,
                  style: AppFontStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ).getFontStyle(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          if (salon.city?.name != null)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.location_city, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  salon.city!.name!,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),

          const SizedBox(height: 8),

          if (salon.address != null)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    salon.address?.replaceAll('&nbsp;', ' ') ?? '',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),
              ],
            ),

          const SizedBox(height: 8),

          if (salon.description != null)
            Text(
              salon.description!
                  .toString()
                  .replaceAll('&nbsp', ' ')
                  .replaceAll(';', ''),
              style: AppFontStyle(fontSize: 13).getFontStyle(),
            ),
          if (salon.timeInfo != null)
            Padding(
              padding: EdgeInsets.only(top: 8),
              child: Opacity(
                opacity: 0.8,
                child: Text(
                  salon.timeInfo!,
                  style: AppFontStyle(fontSize: 12).getFontStyle(),
                ),
              ),
            ),

          // const SizedBox(height: 8),
          // GWidgetButton(
          //   width: 150,
          //   padding: 0,
          //   fontSize: 16,
          //   backgroundColor: Colors.transparent,
          //   text: S.of(context).BookNow,
          //   colorText: AppColors.primary,
          //   border: Border.all(color: AppColors.primary),
          //   onPressed: () async {
          //     await Navigator.pushNamed(context, SalonDetailScr.route,
          //         arguments: SalonDetailArgu(salon: salon).toArgu());
          //   },
          // )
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
