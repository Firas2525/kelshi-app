import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:super_app/features/healthcare/data/models/hospital_model.dart';
import 'package:super_app/features/healthcare/presentation/screens/hospital_info_scr.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../start/presentation/widgets/healthcare_start_details.dart';
import '../../../start/presentation/widgets/property_start_card.dart';

class HospitalsCards extends StatelessWidget {
  const HospitalsCards({super.key, required this.hospitals});

  final List<Hospital> hospitals;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 325,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: hospitals.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) {
                  return HospitalInfoScr(
                    hospitalId: hospitals[index].id,
                  );
                },
              ));
            },
            child: HospitalStartDetails(hospital: hospitals[index]),
          );
        },
      ),
    );
  }
}

class HospitalStartDetails extends StatelessWidget {
  const HospitalStartDetails(
      {super.key,
      this.fromSearch = false,
      this.withRate = false,
      this.hospital});

  final Hospital? hospital;
  final bool fromSearch;
  final bool withRate;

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
          HealthcareStartTop(
            fromSearch: fromSearch,
            hospital: hospital,
          ),
          HealthcareStartBottom(
            fromSearch: fromSearch,
            withRate: withRate,
            hospital: hospital,
          )
        ],
      ),
    );
  }
}

class HealthcareStartBottom extends StatelessWidget {
  const HealthcareStartBottom(
      {super.key,
      required this.withRate,
      required this.fromSearch,
      this.hospital});

  final bool fromSearch;

  final Hospital? hospital;
  final bool withRate;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    // try to get current user coords from ProfileBloc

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
                '${hospital!.title}'
                    .toString()
                    .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                    .replaceAll(';', ''),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFontStyle(fontWeight: FontWeight.w800).getFontStyle(),
              ),
              const SizedBox(height: 5),
              _spec(Icons.location_on, hospital?.locationName ?? ''),
              const SizedBox(height: 5),
              _spec(
                Icons.timer,
                hospital!.startTime == null || hospital!.endTime == null
                    ? S.of(context).closed
                    : "${S.of(context).from} ${firstNChars(hospital!.startTime.toString(), 5)} ${S.of(context).to} ${firstNChars(hospital!.endTime.toString(), 5)}",
              ),
              const SizedBox(height: 5),
              _spec(Icons.social_distance_sharp, hospital!.distance ?? ""),
              const SizedBox(height: 5),
            ],
          ),
        ),
        const Divider(height: 1),
        const SizedBox(height: 5), // Button
        PropStartCardWidgetButtons(
            id: -1,
            saveLeads: false,
            onPhone: () {},
            phone: hospital == null ? hospital!.phone : hospital!.phone ?? ''),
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
          text.toString().replaceAll('&nbsp', ' ').replaceAll(';', '').replaceAll('\n', ' '),
          style: AppFontStyle().getFontStyle(),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}

class HealthcareStartTop extends StatefulWidget {
  const HealthcareStartTop(
      {super.key, required this.fromSearch, this.hospital});

  final bool fromSearch;
  final Hospital? hospital;

  @override
  State<HealthcareStartTop> createState() => _HealthcareStartTopState();
}

class _HealthcareStartTopState extends State<HealthcareStartTop> {
  int _currentIndex = 0;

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
            child: widget.hospital != null
                ? widget.hospital!.images.isNotEmpty
                    ? PageView.builder(
                        // controller: _pageController,
                        itemCount: widget.hospital!.images.length,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          return NetworkImageWithFallback(
                            imageUrl: widget.hospital!.images[index],
                            fit: BoxFit.cover,
                            width: double.infinity,

                            defaultImg: ImgAsset.hospitalDefaultImage,
                          );
                        },
                      )
                    : const NetworkImageWithFallback(
                        imageUrl: "",
              defaultImg: ImgAsset.hospitalDefaultImage,
                      )
                : widget.hospital!.images.isNotEmpty
                    ? PageView.builder(
                        itemCount: widget.hospital!.images.length,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          return NetworkImageWithFallback(
                            imageUrl: widget.hospital!.images[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            defaultImg: ImgAsset.hospitalDefaultImage,
                          );
                        },
                      )
                    : const NetworkImageWithFallback(
                        imageUrl: "",
              defaultImg: ImgAsset.hospitalDefaultImage,
                      ),
          ),
        ),
      ],
    );
  }
}
