import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_by_id_uc.dart';
import 'package:super_app/features/healthcare/presentation/controller/healthcare_bloc.dart';
import 'package:super_app/features/healthcare/presentation/screens/doctor_info_scr.dart';
import 'package:super_app/features/property/presentation/widgets/property_card/prop_card_widget_buttons.dart';
import 'package:super_app/features/start/presentation/widgets/property_start_card.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../core/general_widgets/g_widget_map.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../../start/presentation/widgets/salon_start_widget_card.dart';
import '../../../trip/presentation/widgets/dashed_line_vertical.dart';
import '../../../user/presentation/screens/login_scr.dart';
import '../../domain/usecases/add_rate.dart';
import '../../domain/usecases/book_clinic.dart';
import '../widgets/clinics_widgets/book_clinic_widget.dart';
import '../widgets/clinics_widgets/clinic_info_widget.dart';
import '../widgets/clinics_widgets/column_clinic_inf_widget.dart';
import '../widgets/clinics_widgets/column_clinic_rate_widget.dart';
import '../widgets/clinics_widgets/details_info_clinic_widget.dart';
import '../widgets/expandable_filter_widget.dart';
import '../widgets/images_slider.dart';
import '../widgets/reviews_dialog.dart';

Color borderPharColor = Color(0xff979797);
Color cardColor = Color(0xff181A20);

class RadiologyInfoScr extends StatefulWidget {
  const RadiologyInfoScr({super.key, required this.radiologyId});

  final int radiologyId;

  @override
  State<RadiologyInfoScr> createState() => _RadiologyInfoScrState();
}

class _RadiologyInfoScrState extends State<RadiologyInfoScr> {
  TextEditingController searchController = TextEditingController();
  String selectedDate = "";
  int typeOfServiceIndex = -1;
  @override
  void initState() {
    context.read<HealthcareBloc>().add(GetRadiologyByIdEvent(
        getRadiologyByIdParameters:
            GetRadiologyByIdParameters(radiologyId: widget.radiologyId.toString())));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(body:
        BlocBuilder<HealthcareBloc, HealthcareState>(builder: (context, state) {
      if (state.getRadiologyByIdState == RequestState.loaded) {
        return Stack(
          children: [
            ListView(
              children: [
                SizedBox(
                    height: 250,
                    child: ImagesSlider(images: state.radiology!.images)),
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

                                    state.radiology!.title,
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
                                      state.radiology!.locationName,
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
                                      state.radiology!.timeInfo,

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
                            state.radiology!.description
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
                SizedBox(height: 15),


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
                        height: 15,
                      ),
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            S.of(context).OperatingHours,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: isLight ? Colors.black : Colors.white),
                            overflow: TextOverflow.ellipsis,
                          )),
                      SizedBox(
                        height: 12,
                      ),
                      Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              border: Border.symmetric(
                                  vertical: BorderSide(
                                      width: 1,
                                      color:
                                      borderPharColor.withOpacity(0.5)))),
                          child: Row(children: [
                            Expanded(
                              child: Text(
                                S.of(context).Day,
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color:
                                    isLight ? Colors.black : Colors.white),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                S.of(context).RadHours,
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color:
                                    isLight ? Colors.black : Colors.white),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),

                          ])),
                      for (int i = 0; i < state.radiology!.workingHours.length; i++)
                        Column(
                          children: [
                            i == 0
                                ? Container(
                              height: 10,
                            )
                                : Divider(
                              color: borderPharColor.withOpacity(0.5),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 20.0),
                              child: Row(children: [
                                Expanded(
                                  child: Text(
                                    state.radiology!.workingHours[i].day,
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: isLight
                                            ? Colors.black
                                            : Colors.white),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Expanded(flex: 2,
                                  child: Text(textAlign: TextAlign.center,
                                    state.radiology!.workingHours[i].endTime==null || state.radiology!.workingHours[i].startTime==null?
                                    S.of(context).closed:
                                    "${S.of(context).from} ${state.radiology!.workingHours[i].startTime.
                                    toString().substring(0,5)
                                    } ${S.of(context).to} ${state.radiology!.workingHours[i].endTime
                                        .
                                    toString().substring(0,5)
                                    }"
                                    ,
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: isLight
                                            ? Colors.black
                                            : Colors.white),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ]),
                            ),
                          ],
                        ),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),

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
                        height: 15,
                      ),
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            S.of(context).PopularTests,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: isLight ? Colors.black : Colors.white),
                            overflow: TextOverflow.ellipsis,
                          )),
                      SizedBox(height: 10,),
                      for (int i = 0; i < state.radiology!.popularTests.length; i++)
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: PopularTestItem(popularTest:
                            state.radiology!.popularTests[i]
                              //        state.radiology!.popularTests[i]
                            )),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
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
                            height: 15,
                          ),
                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Text(
                              S.of(context).AcceptedInsurance,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: isLight ? Colors.black : Colors.white),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 20.0),
                            child:state.radiology!.insurances==null
                                ?Container(): Wrap(
                                crossAxisAlignment: WrapCrossAlignment.start,
                                children:List.generate(
                                    state.radiology!.insurances.length,
                                        (index) => InkWell(
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            left: 4, right: 4, bottom: 8),
                                        decoration: BoxDecoration(
                                            color: isLight
                                                ? Colors.white
                                                : Colors.white24,
                                            borderRadius:
                                            BorderRadius.circular(7)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 6.5),
                                        child: Text(state.radiology!.insurances[index].name,
                                            style: AppFontStyle(
                                                color: isLight
                                                    ? Colors.black87
                                                    : Colors.white70,
                                                fontSize: 13.5)
                                                .getFontStyle()),
                                      ),
                                    ))),
                          ),
                          SizedBox(height: 10),
                        ])),


                SizedBox(height: 15),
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
                      latitude: state.radiology!.lat,
                      longitude: state.radiology!.lng),
                ),
                SizedBox(height: 20),

                const SizedBox(height: 10),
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
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            S.of(context).RadiologyRate    ,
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
                                    color:  state.radiology?.averageRating == null
                                        ? isLight
                                        ? Colors.black.withOpacity(0.6)
                                        : Colors.white.withOpacity(0.6)
                                        : state.radiology!.averageRating >= index + 1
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
                                    "${state.radiology!.averageRating.toString() == "null" ? 0
                                        : first3Chars(state.radiology!.averageRating.toString())}"
                                        " (${state.radiology!.reviews.length})"
                                    ,    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: isLight?Colors.black.withOpacity(0.7):Colors.white.withOpacity(0.7)),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return RadiologyReviewsDialog(
                                            reviews: state.radiology!.reviews
                                               ,
                                            id:  "${state.radiology!.id}",
                                            type: "radiology" ,
                                          );


                                    });},
                                    child: Text(
                                      S.of(context).ViewReviews
                                      ,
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
                      const SizedBox(height: 20),
                    ],
                  ),
                ),

                SizedBox(height: 95),
              ],
            ), 
            if (state.radiology?.phone != null)
              Align(
                  alignment: Alignment.bottomCenter,
                  child:SafeArea(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        color: Colors.white12,
                        child: GWidgetCallButtons(
                          phone: state.radiology!.phone,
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
                      phone: state.radiology!.phone ?? "",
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


class PopularTestItem extends StatelessWidget {
  const PopularTestItem({super.key, required this.popularTest,});

  final PopularTestModel popularTest;
  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0,vertical: 5),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Row(
          children: [
            Expanded(flex: 3 ,
              child: Row(
                children: [
                  Container(
                    height: 65,
                    width: 65,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),

                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        height: 65,
                        width: 65,
                        child: true
                            ? NetworkImageWithFallback(
                          imageUrl: "",
                          defaultImg: ImgAsset.radiology,
                        )
                            : Image.network(
                          "popularTest.image",
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                    ,
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10,),
                        Text(
                          popularTest.title,
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color:isLight?Colors.black: Colors.white),
                        ),
                        Text(
                          "${popularTest.description}",
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color:  isLight ? Colors.black.withOpacity(0.6) : Colors.white.withOpacity(0.6)),
                        ),
                        SizedBox(height: 10,),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Text(textAlign: TextAlign.end,
                "${popularTest.price}",
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class RadiologyReviewsDialog extends StatefulWidget {
  const RadiologyReviewsDialog(
      {super.key, required this.reviews, required this.id, required this.type});

  final String id;
  final String type;
  final List<ReviewModel> reviews;

  @override
  State<RadiologyReviewsDialog> createState() => _RadiologyReviewsDialogState();
}

class _RadiologyReviewsDialogState extends State<RadiologyReviewsDialog> {
  final TextEditingController reviewController = TextEditingController();
  int rate = 0;
  bool isAddingReview = false;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom, // 👈 الحل السحري
        ),
        child: SingleChildScrollView(
            child: Container(
                width: MediaQuery.of(context).size.width,
                margin: const EdgeInsets.only(
                    left: 20, right: 20, bottom: 80, top: 100),
                height: MediaQuery.of(context).size.height * 0.7,
                decoration: BoxDecoration(
                  color: isLight ? Colors.black : Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Container(
                    decoration: BoxDecoration(
                      color: isLight
                          ? Colors.white.withOpacity(0.9)
                          : Theme.of(context)
                          .scaffoldBackgroundColor
                          .withOpacity(0.9),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: BlocConsumer<HealthcareBloc, HealthcareState>(
                        listener: (context, state) {
                          if (isAddingReview && state.reviewsState == RequestState.loaded) {

                              context.read<HealthcareBloc>().add(GetRadiologyByIdEvent(
                                  getRadiologyByIdParameters:
                                  GetRadiologyByIdParameters(
                                      radiologyId: widget.id.toString())));


                            // إغلاق الديالوغ بعد تحديث البيانات بتأخير قليل
                            Future.delayed(const Duration(milliseconds: 300), () {
                              if (mounted && Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              }
                            });

                            // إعادة تعيين الحالة
                            isAddingReview = false;
                          }
                        }, builder: (context, state) {
                      if (state.reviewsState == RequestState.loaded ||
                          state.reviewsState == RequestState.error) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),

                            // Title
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                S.of(context).Reviews,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: isLight ? Colors.black : Colors.white,
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            // ---------------- Reviews List ---------------------
                            Expanded(
                              child: Container(
                                margin:
                                const EdgeInsets.symmetric(horizontal: 20),
                                decoration: BoxDecoration(
                                  color: isLight
                                      ? Colors.white
                                      : Theme.of(context)
                                      .scaffoldBackgroundColor,
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: widget.reviews.isEmpty
                                    ? Center(
                                  child: Text(
                                    S.of(context).NoReviews,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: isLight
                                          ? Colors.black
                                          : Colors.white,
                                    ),
                                  ),
                                )
                                    : ListView.builder(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 15),
                                  itemCount: widget.reviews.length,
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final r = widget.reviews[index];

                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10.0, vertical: 1),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          // Header Row
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  CircleAvatar(
                                                    radius: 18,
                                                    backgroundImage:
                                                    NetworkImage(
                                                      r.user?.image ?? "",
                                                    ),
                                                    backgroundColor: isLight
                                                        ? Colors.black
                                                        .withOpacity(
                                                        0.6)
                                                        : Colors.white
                                                        .withOpacity(
                                                        0.6),
                                                  ),
                                                  const SizedBox(
                                                      width: 10),
                                                  Text(
                                                    r.user?.name ?? "",
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                      color: isLight
                                                          ? Colors.black
                                                          : Colors.white,
                                                    ),
                                                  )
                                                ],
                                              ),

                                              // Rating stars
                                              Row(
                                                children: [
                                                  Row(
                                                    children:
                                                    List.generate(
                                                      5,
                                                          (i) => Image.asset(
                                                        ImgAsset
                                                            .star1Icon,
                                                        height: 14,
                                                        width: 14,
                                                        color: double.parse(r
                                                            .rating
                                                            .toString()) <
                                                            i + 1
                                                            ? (isLight
                                                            ? Colors
                                                            .black
                                                            .withOpacity(
                                                            0.6)
                                                            : Colors
                                                            .white
                                                            .withOpacity(
                                                            0.6))
                                                            : null,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                      width: 5),
                                                  Text(
                                                    r.rating.toString(),
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                      color: Colors.white
                                                          .withOpacity(
                                                          0.7),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 8),

                                          Padding(
                                            padding: const EdgeInsets
                                                .symmetric(
                                                horizontal: 10),
                                            child: Text(
                                              r.feedback,
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight:
                                                FontWeight.w400,
                                                color: isLight
                                                    ? const Color(
                                                    0xff2A2A2A)
                                                    .withOpacity(0.6)
                                                    : Colors.white
                                                    .withOpacity(0.6),
                                              ),
                                            ),
                                          ),

                                          const SizedBox(height: 5),
                                          const Divider()
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Add Review Title
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                S.of(context).AddYourReview,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: isLight ? Colors.black : Colors.white,
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            Material(
                              color: Colors.transparent,
                              child: Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                                child: Stack(
                                  children: [
                                    Container(
                                      height: 110,
                                      padding: EdgeInsets.only(bottom: 25),
                                      decoration: BoxDecoration(
                                          color: isLight
                                              ? Colors.white
                                              : Theme.of(context)
                                              .scaffoldBackgroundColor,
                                          borderRadius:
                                          BorderRadius.circular(25)),
                                      child: TextFormField(
                                        controller: reviewController,
                                        decoration: InputDecoration(
                                          hintText:
                                          S.of(context).WriteYourReview,
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(25),
                                              borderSide: BorderSide(
                                                  width: 1,
                                                  color: isLight
                                                      ? Colors.white
                                                      : Theme.of(context)
                                                      .scaffoldBackgroundColor)),
                                          focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(25),
                                              borderSide: BorderSide(
                                                  width: 1,
                                                  color: isLight
                                                      ? Colors.white
                                                      : Theme.of(context)
                                                      .scaffoldBackgroundColor)),
                                        ),
                                        maxLines: 3,
                                      ),
                                    ),
                                    Positioned(
                                      right: 15,
                                      left: 15,
                                      bottom: 15,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: List.generate(
                                              5,
                                                  (i) => GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    rate = i + 1;
                                                  });
                                                },
                                                child: Image.asset(
                                                  ImgAsset.star1Icon,
                                                  height: 24,
                                                  width: 24,
                                                  color: i >= rate
                                                      ? (isLight
                                                      ? Colors.black
                                                      .withOpacity(0.6)
                                                      : Colors.white
                                                      .withOpacity(0.6))
                                                      : null,
                                                ),
                                              ),
                                            ),
                                          ),
                                          GestureDetector(
                                            child: GWidgetButton(
                                              backgroundColor:
                                              AppColors.primary,
                                              onPressed: () {
                                                if(App.userModel.token!=null){
                                                  setState(() {
                                                    isAddingReview = true;
                                                  });

                                                  context
                                                      .read<HealthcareBloc>()
                                                      .add(AddReviewEvent(
                                                      addRateParameters:
                                                      AddRateParameters(
                                                          rate: "$rate",
                                                          review:
                                                          reviewController
                                                              .text,
                                                          reviewableId:
                                                          widget.id,
                                                          reviewableType:
                                                          widget
                                                              .type)));}
                                                else{
                                                  Navigator.pushNamed(context, LoginScr.route);
                                                }
                                              },
                                              width: 80,
                                              heigth: 30,
                                              raduis: 25,
                                              text: S.of(context).Add,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),
                          ],
                        );
                      } else {
                        return Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        );
                      }
                    })))));
  }
}