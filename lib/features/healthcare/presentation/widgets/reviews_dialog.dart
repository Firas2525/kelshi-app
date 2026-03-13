import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_txt_field.dart';
import 'package:super_app/features/healthcare/data/models/review_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/add_rate.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../core/utils/enums.dart';
import '../../../../../generated/l10n.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../../user/presentation/screens/login_scr.dart';
import '../../domain/usecases/get_doctors_and_nurses.dart';
import '../controller/healthcare_bloc.dart';
import '../screens/rate_success_scr.dart';

class ReviewsDialog extends StatefulWidget {
  const ReviewsDialog(
      {super.key, required this.reviews, required this.id, required this.type});

  final String id;
  final String type;
  final List<Review> reviews;

  @override
  State<ReviewsDialog> createState() => _ReviewsDialogState();
}

class _ReviewsDialogState extends State<ReviewsDialog> {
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
                        // تحديث الصفحة الخلفية أولاً ثم إغلاق الديالوغ
                        if (widget.type == "clinic") {
                          context.read<HealthcareBloc>().add(GetClinicByIdEvent(
                              getBusinessByIdParameters:
                                  GetBusinessByIdParameters(
                                      id: widget.id.toString(),
                                      type: "clinic")));
                        } else if (widget.type == "pharmacy") {
                          context.read<HealthcareBloc>().add(
                              GetPharmacyByIdEvent(
                                  getBusinessByIdParameters:
                                      GetBusinessByIdParameters(
                                          id: widget.id.toString(),
                                          type: "pharmacy")));
                        } else if (widget.type == "doctor" || widget.type == "nurse") {
                          context.read<HealthcareBloc>().add(GetDoctorByIdEvent(
                              getBusinessByIdParameters:
                                  GetBusinessByIdParameters(
                                      id: widget.id.toString(),
                                      type: "doctor")));
                        }
                        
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
                                                                          .rate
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
                                                          r.rate.toString(),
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
                                                    r.review,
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
