import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/healthcare/presentation/screens/pharmacy_info_scr.dart'
;
import 'package:super_app/features/home/data/models/business_model/business_model.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_locale.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../profile/presentation/controller/profile_bloc.dart';

class SavedHealthcareItemWidget extends StatelessWidget {
  const SavedHealthcareItemWidget(
      {super.key,
        required this.onPress,
        required this.savedItem,
        this.deleteLoading = false});

  final Function() onPress;
  final BusinessModel savedItem;
  final bool deleteLoading;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    final localeController =
    LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;

    return GestureDetector(
      onTap: () {

      },
      child: HealthcareDetails(
        healthcareItem: savedItem,
        fromSearch: true,
      ),
    );
  }
}

class HealthcareDetails extends StatelessWidget {
  const HealthcareDetails(
      {super.key, this.fromSearch = false, required this.healthcareItem});

  final BusinessModel healthcareItem;
  final bool fromSearch;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      margin:
      fromSearch ? EdgeInsets.only(right: 0) : EdgeInsets.only(right: 10),
      width: 198,
      decoration: BoxDecoration(
          color: isLight ? Colors.white : cardColor,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
              width: fromSearch ? 0.93 : 0.5,
              color: borderPharColor.withOpacity(0.5))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HealthcareTop(
            savedItem: healthcareItem,
            fromSearch: fromSearch,
          ),
          HealthcareBottom(savedItem: healthcareItem, fromSearch: fromSearch)
        ],
      ),
    );
  }
}

class HealthcareBottom extends StatelessWidget {
  const HealthcareBottom(
      {super.key, required this.savedItem, this.fromSearch = false});

  final BusinessModel savedItem;
  final bool fromSearch;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    // try to get current user coords from ProfileBloc
    final profile =
    context.select((ProfileBloc bloc) => bloc.state.profileModel);
    final userLat = double.tryParse(profile.lat ?? '');
    final userLng = double.tryParse(profile.lng ?? '');
    String distanceText() {
      final pharmLat = double.tryParse(savedItem.lat.toString());
      final pharmLng = double.tryParse(savedItem.lng.toString());
      if (userLat == null ||
          userLng == null ||
          pharmLat == null ||
          pharmLng == null) {
        return "";
      }
      final d = _distanceBetween(userLat, userLng, pharmLat, pharmLng);
      if (d < 1) return "${(d * 1000).toStringAsFixed(0)} m"; // meters
      return "${d.toStringAsFixed(2)} km";
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                savedItem.name.toString(),
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isLight ? Colors.black : Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
              Row(
                children: [
                  Image.asset(
                    ImgAsset.routingIcon,
                    height: 16,
                    width: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    distanceText(),
                    style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w400,
                        color: isLight
                            ? Colors.black.withOpacity(0.7)
                            : Colors.white.withOpacity(0.7)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          RowImageTextCard(
            image: ImgAsset.locationIcon,
            text: savedItem.address.toString().replaceAll('&nbsp', ' ').replaceAll("</p>", '').replaceAll('<p>', '').replaceAll(';', ''),
            color: Colors.white,
          ),
          const SizedBox(height: 6),
          RowImageTextCard(
            image: ImgAsset.clockImage,
            text: savedItem.timeInfo.toString(),
            color: AppColors.primary,
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }

  double _distanceBetween(double lat1, double lon1, double lat2, double lon2) {
    const R = 6371;
    final dLat = _deg2rad(lat2 - lat1);
    final dLon = _deg2rad(lon2 - lon1);
    final a = (sin(dLat / 2) * sin(dLat / 2)) +
        cos(_deg2rad(lat1)) *
            cos(_deg2rad(lat2)) *
            (sin(dLon / 2) * sin(dLon / 2));
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _deg2rad(double deg) => deg * (pi / 180);
}

class HealthcareTop extends StatefulWidget {
  const HealthcareTop({
    super.key,
    required this.savedItem,
    this.fromSearch = false,
  });

  final bool fromSearch;
  final BusinessModel savedItem;

  @override
  State<HealthcareTop> createState() => _HealthcareTopState();
}

class _HealthcareTopState extends State<HealthcareTop> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
      child: SizedBox(
        height: widget.fromSearch ? 246 : 132,
        width: double.infinity,
        child: widget.savedItem.images!.isNotEmpty
            ? NetworkImageWithFallback(
          imageUrl:
          widget.savedItem.images?.first ?? "",
          fit: BoxFit.cover,
          width: double.infinity,

          defaultImg: ImgAsset.healthcareDefaultImage,
        )
            : NetworkImageWithFallback(
    imageUrl:"",
          defaultImg: ImgAsset.healthcareDefaultImage,
      ),
    ));
  }
}

String toAmPmNoIntl(String input) {
  String norm(String s) {
    const ar = '٠١٢٣٤٥٦٧٨٩', en = '0123456789';
    final map = {for (var i = 0; i < 10; i++) ar[i]: en[i]};
    return s.split('').map((c) => map[c] ?? c).join();
  }

  final cleaned = norm(input).replaceAll(RegExp(r'[^0-9:]'), '');
  final h = int.parse(cleaned.split(':').first);
  final isPm = h >= 12;
  final hour12 = (h % 12 == 0) ? 12 : h % 12;
  return '$hour12 ${isPm ? 'PM' : 'AM'}';
}

class RowImageTextCard extends StatelessWidget {
  const RowImageTextCard(
      {super.key,
        required this.image,
        required this.text,
        required this.color});

  final String image;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          image,
          height: 16,
          width: 16,
          color: color == AppColors.primary
              ? color
              : isLight
              ? Colors.black
              : null,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w400,
                color: color == AppColors.primary
                    ? color
                    : isLight
                    ? Colors.black.withOpacity(0.7)
                    : Colors.white.withOpacity(0.7)),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
