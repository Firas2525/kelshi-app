import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors_and_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_by_id_uc.dart';
import 'package:super_app/features/healthcare/presentation/controller/healthcare_bloc.dart';
import 'package:super_app/features/healthcare/presentation/screens/doctor_info_scr.dart';
import 'package:super_app/features/property/presentation/widgets/property_card/prop_card_widget_buttons.dart';
import 'package:super_app/features/start/presentation/widgets/property_start_card.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../core/general_widgets/g_widget_map.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../../start/presentation/widgets/salon_start_widget_card.dart';
import '../../../trip/presentation/widgets/dashed_line_vertical.dart';
import '../../domain/usecases/book_clinic.dart';
import '../widgets/clinics_widgets/book_clinic_widget.dart';
import '../widgets/clinics_widgets/clinic_info_widget.dart';
import '../widgets/clinics_widgets/column_clinic_inf_widget.dart';
import '../widgets/clinics_widgets/column_clinic_rate_widget.dart';
import '../widgets/clinics_widgets/details_info_clinic_widget.dart';
import '../widgets/expandable_filter_widget.dart';
import '../widgets/images_slider.dart';

Color borderPharColor = Color(0xff979797);
Color cardColor = Color(0xff181A20);

class HospitalInfoScr extends StatefulWidget {
  const HospitalInfoScr({super.key, required this.hospitalId});

  final int hospitalId;

  @override
  State<HospitalInfoScr> createState() => _HospitalInfoScrState();
}

class _HospitalInfoScrState extends State<HospitalInfoScr> {
  TextEditingController searchController = TextEditingController();
  String selectedDate = "";
  int typeOfServiceIndex = -1;
  @override
  void initState() {
    context.read<HealthcareBloc>().add(GetHospitalByIdEvent(
        getHospitalParameters:
            GetHospitalParameters(hospitalId: widget.hospitalId.toString())));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(body:
        BlocBuilder<HealthcareBloc, HealthcareState>(builder: (context, state) {
      if (state.getHospitalByIdState == RequestState.loaded) {
        return Stack(
          children: [
            ListView(
              children: [
                SizedBox(
                    height: 250,
                    child: ImagesSlider(images: state.hospital!.images)),
                SizedBox(
                  height: 20,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isLight
                          ? Colors.grey.withValues(alpha: 0.1)
                          : Colors.white12,
                      border: Border.all(
                          color: isLight
                              ? Colors.grey.withValues(alpha: 0.5)
                              : Colors.white24)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                      ),

                      Center(
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AnimatedSize(
                                  duration: Duration(milliseconds: 200),
                                  curve: Curves.easeInOut,
                                  child: InkWell(

                                    child: Text(

                                    state.hospital!.title,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 20, fontWeight: FontWeight.w400, color: isLight?Colors.black:Colors.white),
                                      overflow: TextOverflow.visible,
                                      maxLines:  null ,
                                    ),
                                  ),
                                ),

                              ],
                            )),
                      ),

                      SizedBox(
                        height: 10,
                      ),
                      Column(
                        children: [
                          Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Divider(
                                color: borderPharColor.withValues(alpha: 0.5),
                              )),
                          SizedBox(
                            height: 5,
                          ),
                          Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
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
                                      state.hospital!.locationName,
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
                          SizedBox(
                            height: 5,
                          ),
                          Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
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
                                      state.hospital!.startTime == null ||
                                              state.hospital!.endTime == null
                                          ? S.of(context).closed
                                          :

                                      "${S.of(context).from} ${firstNChars(state.hospital!.startTime.toString(),5)} ${S.of(context).to} ${firstNChars(state.hospital!.endTime.toString(),5)}",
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
                            height: 5,
                          ),
                        ],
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
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            S.of(context).Description,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: isLight ? Colors.black : Colors.white),
                            overflow: TextOverflow.ellipsis,
                          )),
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            state.hospital!.description
                                .toString()
                                .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                                .replaceAll("</p>", '')
                                .replaceAll('<p>', '')
                                .replaceAll(';', ''),
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: isLight
                                    ? Colors.black.withOpacity(0.6)
                                    : Colors.white.withOpacity(0.6)),
                          )),
                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    S.of(context).Services,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: isLight ? Colors.black : Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  height: 200,
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  child: ListView.separated(
                      separatorBuilder: (context, index) => SizedBox(
                            width: 10,
                          ),
                      scrollDirection: Axis.horizontal,
                      itemCount: state.hospital!.services.length,
                      itemBuilder: (context, index) => Container(
                            height: 200,
                            width: 280,
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: isLight
                                    ? Colors.grey.withValues(alpha: 0.1)
                                    : Colors.white12,
                                border: Border.all(
                                    color: isLight
                                        ? Colors.grey.withValues(alpha: 0.5)
                                        : Colors.white24)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 15,
                                ),
                                CircleAvatar(
                                  backgroundColor:
                                      AppColors.primary.withOpacity(0.2),
                                  backgroundImage: NetworkImage(
                                      state.hospital!.services[index].image),
                                  radius: 26,
                                  child: SizedBox(
                                    height: 15,
                                    width: 15,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  state.hospital!.services[index].title,
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: isLight
                                          ? Colors.black
                                          : Colors.white),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Expanded(
                                  child: Text(
                                    state.hospital!.services[index].description
                                        .toString()
                                        .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                                        .replaceAll(';', ''),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        color: isLight
                                            ? Colors.black
                                            : Colors.white),
                                    //overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                              ],
                            ),
                          )),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    S.of(context).LocationOnTheMap,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: isLight ? Colors.black : Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: GWidgetMap(
                      latitude: state.hospital!.lat,
                      longitude: state.hospital!.lng),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    S.of(context).FAQ,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: isLight ? Colors.black : Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if(state.hospital!.faqs.isEmpty)Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                    child: Center(
                      child: Text(
                        S.of(context).noItems,
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isLight
                                ? Colors.black.withOpacity(0.6)
                                : Colors.white.withOpacity(0.6)),
                      ),
                    )),
                for (int index = 0;
                    index < state.hospital!.faqs.length;
                    index++)
                  Padding(
                    padding: EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isLight
                            ? Colors.grey.withValues(alpha: 0.1)
                            : Colors.white12,
                        border: Border.all(
                          color: isLight
                              ? Colors.grey.withValues(alpha: 0.5)
                              : Colors.white24,
                        ),
                      ),
                      child: ExpandableFilterWidget(
                        title: state.hospital!.faqs[index].question,
                        description: state.hospital!.faqs[index].answer
                            .toString()
                            .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                            .replaceAll(';', ''),
                        isLight: isLight,
                      ),
                    ),
                  ),
                SizedBox(height: 95),
              ],
            ), 
            if (state.hospital?.phone != null)
              Align(
                  alignment: Alignment.bottomCenter,
                  child:SafeArea(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        color: Colors.white12,
                        child: GWidgetCallButtons(
                          phone: state.hospital!.phone,
                          height: 45,
                          id: -1,
                          isProp: false,
                          saveLeads: false,

                        ),
                      )))/*
            Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: PropStartCardWidgetButtons(
                      isProp: false,
                      phone: state.hospital!.phone ?? "",
                      id: 0,
                    )))*/
          ],
        );
      } else {
        return Center(
            child: CircularProgressIndicator(
          color: AppColors.primary,
        ));
      }
    }));
  }
}
