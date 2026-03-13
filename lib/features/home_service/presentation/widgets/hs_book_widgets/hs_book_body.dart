import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/features/home_service/domain/usecases/add_home_service_review_uc.dart';
import 'package:super_app/features/home_service/presentation/controller/home_serv_bloc.dart';
import 'package:super_app/features/home_service/presentation/screens/hs_confirm_book_scr.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../../generated/l10n.dart';
import '../../../../salon/data/models/service_model/review_model/review_model.dart';
import '../../../../salon/data/models/service_model/review_model/user.dart';
import '../../../../salon/presentation/widgets/review_widgets/review_widget_add.dart';
import '../../../../salon/presentation/widgets/review_widgets/review_widget_reviews.dart';
import '../../../../salon/presentation/widgets/review_widgets/review_widget_summary.dart';
import '../../../../../core/general_models/home_service_model/g_model_service.dart';
import 'hs_book_widget_cost.dart';
import 'hs_book_widget_service.dart';

class HsBookBody extends StatefulWidget {
  const HsBookBody({
    super.key,
    required this.homeServiceModel,
    required this.reviewLoading,
  });
  final GModelService homeServiceModel;
  final bool reviewLoading;

  @override
  State<HsBookBody> createState() => _HsBookBodyState();
}

class _HsBookBodyState extends State<HsBookBody> {
  DateTime? datePicked;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
            child: Column(
          children: [
            Padding(
              padding:
                  EdgeInsets.only(left: 20, right: 20, top: 25, bottom: 22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back,
                          color: isLight ? Colors.black : Colors.white,
                          size: 25)),
                  // Text(S.of(context).BookNow,
                  //     style: AppFontStyle(
                  //             fontWeight: FontWeight.w400, fontSize: 16)
                  //         .getFontStyle()),
                  SizedBox()
                ],
              ),
            ),
            GWidgetDivider(height: 10),
            SizedBox(
              height: 10,
            ),
            Expanded(
                child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Padding(
                  padding: EdgeInsets.all(20),
                  child: SingleChildScrollView(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HsBookWidgetService(
                          homeServiceModel: widget.homeServiceModel),
                      SizedBox(height: 15),
                      // HsBookWidgetDatePick(
                      //   onChanged: (dateTime) {
                      //     setState(() {
                      //       datePicked = dateTime;
                      //     });
                      //   },
                      //   schedules:
                      //       widget.homeServiceModel.serviceSchedules ?? [],
                      // ),
                      // SizedBox(height: 25),
                      HsBookWidgetCost(gModelService: widget.homeServiceModel),
                      SizedBox(height: 25),
                      // HsBookWidgetCompany(),
                      ReviewWidgetSummary(
                        ratings: widget.homeServiceModel.reviw
                                ?.map((e) => e.rating ?? 0)
                                .toList() ??
                            [],
                        padding: EdgeInsets.zero,
                      ),
                      if (App.userModel.token != null)
                        ReviewWidgetAdd(
                            onSubmit: (review) async {
                              if (review != null) {
                                context.read<HomeServBloc>().add(
                                    AddHomeServiceReviewEvent(
                                        addHomeServiceReviewParameters:
                                            AddHomeServiceReviewParameters(
                                                serviceID: widget
                                                        .homeServiceModel.id ??
                                                    -1,
                                                rate: review.rate,
                                                review: review.text)));
                              }
                            },
                            loading: widget.reviewLoading),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.grey.withValues(alpha: 0.68),
                                width: 0.4)),
                        child: Column(
                          children: List.generate(
                              widget.homeServiceModel.reviw?.length ?? 0,
                              (index) => ReviewCard(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 15),
                                  review: ReviewModel(
                                      review: widget.homeServiceModel
                                          .reviw?[index].feedback,
                                      rate: (widget.homeServiceModel
                                                  .reviw?[index].rating ??
                                              0)
                                          .toString(),
                                      user: User(
                                          name: widget.homeServiceModel
                                              .reviw?[index].userName,
                                          image: widget.homeServiceModel
                                              .reviw?[index].userImage)))),
                        ),
                      ),
                      SizedBox(height: 110)
                    ],
                  )),
                ),
                Container(
                    padding: EdgeInsets.all(10),
                    color: isLight ? Colors.white : Colors.white12,
                    child: GWidgetCallButtons(
                      id: -1,
                      saveLeads: false,
                      isProp: false,
                      phone: widget.homeServiceModel.providerPhone ?? '',
                      onBook: () async {
                        if (datePicked != null) {
                          await Navigator.pushNamed(
                              context, HsConfirmBookScr.route,
                              arguments: HsConfirmBookArgu(
                                      location:
                                          widget.homeServiceModel.address ??
                                              S.of(context).noAddress,
                                      datePicked: datePicked!,
                                      service: widget.homeServiceModel)
                                  .toArgu());
                          return;
                        }
                        App.snackBar(
                            body: S.of(context).appointment_is_required,
                            isSucess: false);
                      },
                    ))
              ],
            ))
          ],
        )));
  }
}
