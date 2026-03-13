import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/app.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/booked_appointments/presentation/screens/book_info_scr.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/salon/domain/usecases/book_salon_uc.dart';
import 'package:super_app/features/salon/domain/usecases/get_services_salon_uc.dart';
import 'package:super_app/features/salon/presentation/controller/salon_bloc.dart';
import 'package:super_app/features/user/presentation/screens/login_scr.dart';

import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../core/general_widgets/g_widget_dates.dart';
import '../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../core/general_widgets/g_widget_map.dart';
import '../../../../generated/l10n.dart';
import '../../../filters/presentation/widgets/filt_widget_options.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_des.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_images.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_title.dart';
import '../../data/models/service_model/review_model/review_model.dart';
import '../../data/models/service_model/working_time_model.dart';
import 'review_widgets/review_widget_reviews.dart';
import 'review_widgets/review_widget_total.dart';

class SalonDetailBody extends StatefulWidget {
  const SalonDetailBody(
      {super.key,
      required this.salon,
      required this.isServicesLoading,
      required this.services,
      required this.isLoading});
  final bool isServicesLoading;
  final bool isLoading;
  final SalonModel salon;
  final List<GModelService> services;

  @override
  State<SalonDetailBody> createState() => _SalonDetailBodyState();
}

class _SalonDetailBodyState extends State<SalonDetailBody> {
  int typeOfServiceIndex = 0;
  int serviceIndex = 0;

  DateTime? pickedDate;

  bool isBookInfo = false;

  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();

  // 🔹 Key to find the map widget and scroll to it
  final GlobalKey _mapKey = GlobalKey();

  @override
  void initState() {
    context.read<SalonBloc>().add(GetServicesSalonEvent(
        getServicesSalonParameters:
            GetServicesSalonParameters(businessID: widget.salon.id!)));
    email = TextEditingController(text: App.userModel.user?.email ?? '');
    phone = TextEditingController(text: App.userModel.user?.phone ?? '');
    super.initState();
  }

  String toClockAmPm(String raw) {
    // remove surrounding quotes and spaces if present
    final dt = DateFormat('HH:mm:ss', 'en').parseStrict(raw); // strict match
    return DateFormat('h:mm a', 'ar').format(dt); // e.g., "3:16 AM"
  }

  String? getTimeInfo() {
    if (widget.services.isNotEmpty && pickedDate != null) {
      List<WorkingTimeModel> workingTimes =
          widget.services[serviceIndex].business?.workingTimes ?? [];
      String datePicked =
          DateFormat('EEEE', 'en').format(pickedDate!).toLowerCase();
      WorkingTimeModel? workingTimeModel = workingTimes
          .where((element) => (element.day?.toLowerCase() ?? '') == datePicked)
          .firstOrNull;
      if (workingTimeModel == null) {
        return null;
      } else if (workingTimeModel.startTime == null ||
          workingTimeModel.endTime == null) {
        return null;
      } else if (workingTimeModel.isClosed == 0) {
        return '${S.of(context).from} ${toClockAmPm(workingTimeModel.startTime.toString())} ${S.of(context).to}  ${toClockAmPm(workingTimeModel.endTime.toString())}';
      }
    }
    return null;
  }

  // 🔹 Helper to scroll to map
  void _scrollToMap() {
    final ctx = _mapKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: isBookInfo
            ? WillPopScope(
                onWillPop: () async {
                  setState(() {
                    isBookInfo = false;
                  });
                  return false;
                },
                child: BookInfoScr(
                  email: email,
                  phone: phone,
                  location: widget.salon.address ?? '',
                  dateTime: pickedDate!,
                  isLoading: widget.isLoading,
                  onBack: () {
                    setState(() {
                      isBookInfo = false;
                    });
                  },
                  service: widget.services[serviceIndex].name ?? '',
                  serviceType: typeOfServiceIndex == 0
                      ? S.of(context).GotoSalon
                      : S.of(context).homeVisit,
                  onBook: () {
                    context.read<SalonBloc>().add(BookSalonEvent(
                        bookSalonParameters: BookParameters(
                            date: pickedDate!,
                            email: email.text.isEmpty ? null : email.text,
                            phoneNumber: phone.text.isEmpty ? null : phone.text,
                            servicesID: widget.services[serviceIndex].id!,
                            type: typeOfServiceIndex == 0
                                ? 'call_booking'
                                : 'home_visit')));
                  },
                ),
              )
            : WillPopScope(
                onWillPop: () async {
                  if (isBookInfo) {
                    setState(() {
                      isBookInfo = false;
                    });
                  } else {
                    Navigator.pop(context);
                  }
                  return false;
                },
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    ListView(
                      children: [
                        ObjDWidgetImages(
                            objectType: ObjectType.salon,
                            images: (widget.salon.images
                                    ?.map((e) => e.toString())
                                    .toList()) ??
                                []),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ObjDWidgetTitle(
                                onCurrencyChanged: () => null,
                                onClickLocation: () {
                                  if (widget.salon.lat != null &&
                                      widget.salon.lng != null) {
                                    _scrollToMap();
                                  } else {
                                    // Optional: show message when no location
                                    App.snackBar(
                                      body: S
                                          .of(context)
                                          .noLocation, // make sure you have this string or replace
                                      isSucess: false,
                                    );
                                  }
                                },
                                title: widget.salon.name ?? '',
                                location: widget.salon.address
                                        ?.replaceAll('&nbsp;', ' ') ??
                                    '',
                                timeInfo: getTimeInfo(),
                              ),
                              if (widget.services.isNotEmpty)
                                if (widget.services[serviceIndex].business
                                        ?.avgReviewModel !=
                                    null)
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 10),
                                      Text(S.of(context).avg_reviews,
                                          style: AppFontStyle(
                                                  fontSize: 16.8,
                                                  fontWeight: FontWeight.w400)
                                              .getFontStyle()),
                                      const SizedBox(height: 10),
                                      ReviewWidgetTotal(
                                          avgRate: widget
                                                  .services[serviceIndex]
                                                  .business
                                                  ?.avgReviewModel
                                                  ?.avgRate ??
                                              0,
                                          totalReviews: widget
                                                  .services[serviceIndex]
                                                  .business
                                                  ?.avgReviewModel
                                                  ?.totalReviews ??
                                              0),
                                      GWidgetDivider(height: 44),
                                    ],
                                  ),
                              if (widget.salon.description?.isNotEmpty ?? false)
                                ObjDWidgetDes(
                                    description:
                                        widget.salon.description ?? ''),
                              // FiltWidgetOptions(
                              //   showDivider:
                              //       widget.salon.description?.isNotEmpty ??
                              //           false,
                              //   title: S.of(context).choosevisittype,
                              //   texts: [
                              //     S.of(context).GotoSalon,
                              //     S.of(context).homeVisit,
                              //   ],
                              //   pickedIndex: typeOfServiceIndex,
                              //   padding: 0,
                              //   onPress: (index) {
                              //     setState(() {
                              //       typeOfServiceIndex = index;
                              //     });
                              //   },
                              // ),
                              // const SizedBox(height: 18),
                              // Text(S.of(context).Services,
                              //     style: AppFontStyle(
                              //       fontSize: 16.8,
                              //       fontWeight: FontWeight.w400,
                              //     ).getFontStyle()),
                              // const SizedBox(height: 15),
                              // widget.services.isEmpty &&
                              //         !widget.isServicesLoading
                              //     ? Opacity(
                              //         opacity: 0.6,
                              //         child: Text(S.of(context).no_services,
                              //             style: AppFontStyle().getFontStyle()),
                              //       )
                              //     : GWidgetLoading(
                              //         isLoading: widget.isServicesLoading,
                              //         body: SizedBox(
                              //           height: 130,
                              //           child: ListView(
                              //             scrollDirection: Axis.horizontal,
                              //             children: List.generate(
                              //                 widget.services.length,
                              //                 (index) => GestureDetector(
                              //                       onTap: () {
                              //                         setState(() {
                              //                           serviceIndex = index;
                              //                         });
                              //                       },
                              //                       child: Container(
                              //                         padding:
                              //                             const EdgeInsets.all(
                              //                                 6),
                              //                         decoration: BoxDecoration(
                              //                             borderRadius:
                              //                                 BorderRadius
                              //                                     .circular(10),
                              //                             border: serviceIndex ==
                              //                                     index
                              //                                 ? Border.all(
                              //                                     color: AppColors
                              //                                         .primary,
                              //                                     width: 0.8)
                              //                                 : null),
                              //                         margin:
                              //                             const EdgeInsets.only(
                              //                                 right: 8),
                              //                         child: Column(
                              //                           crossAxisAlignment:
                              //                               CrossAxisAlignment
                              //                                   .center,
                              //                           children: [
                              //                             CircleAvatar(
                              //                               radius: 35,
                              //                               backgroundImage: widget
                              //                                           .services[
                              //                                               index]
                              //                                           .image ==
                              //                                       null
                              //                                   ? null
                              //                                   : NetworkImage(widget
                              //                                       .services[
                              //                                           index]
                              //                                       .image!),
                              //                               backgroundColor:
                              //                                   Colors.white,
                              //                             ),
                              //                             const SizedBox(
                              //                                 height: 4),
                              //                             Text(
                              //                                 widget
                              //                                         .services[
                              //                                             index]
                              //                                         .name ??
                              //                                     '',
                              //                                 style: AppFontStyle(
                              //                                         fontWeight:
                              //                                             FontWeight
                              //                                                 .bold)
                              //                                     .getFontStyle()),
                              //                             Text(
                              //                                 widget
                              //                                         .services[
                              //                                             index]
                              //                                         .price ??
                              //                                     S
                              //                                         .of(
                              //                                             context)
                              //                                         .price_not_announced,
                              //                                 style: AppFontStyle(
                              //                                         fontSize:
                              //                                             11)
                              //                                     .getFontStyle())
                              //                           ],
                              //                         ),
                              //                       ),
                              //                     )),
                              //           ),
                              //         )),
                              // const SizedBox(height: 10),
                              // if (widget.services.isNotEmpty)
                              //   widget.services[serviceIndex].serviceSchedules
                              //               ?.isEmpty ??
                              //           true
                              //       ? Opacity(
                              //           opacity: 0.6,
                              //           child: Text(
                              //               S.of(context).NoTimeScheduled,
                              //               style:
                              //                   AppFontStyle().getFontStyle()),
                              //         )
                              //       : GWidgetDates(
                              //           showStatus: false,
                              //           dateTimePicked: pickedDate,
                              //           dates: widget.services[serviceIndex]
                              //                   .serviceSchedules
                              //                   ?.map((e) => e.date == null
                              //                       ? DateTime.now()
                              //                       : DateTime.parse(e.date!))
                              //                   .toList() ??
                              //               [],
                              //           onPick: (dateTimePicked) {
                              //             setState(() {
                              //               pickedDate = dateTimePicked;
                              //             });
                              //           },
                              //         ),
                              GWidgetDivider(height: 29),
                              if (widget.salon.lat != null &&
                                  widget.salon.lng != null)
                                // 🔹 Map wrapped with key so we can scroll to it
                                Container(
                                  key: _mapKey,
                                  child: GWidgetMap(
                                    latitude: double.parse(widget.salon.lat!),
                                    longitude: double.parse(widget.salon.lng!),
                                  ),
                                ),
                              GWidgetDivider(
                                height: 25,
                              ),
                              ReviewWidgetReviews(
                                  loading: widget.isServicesLoading,
                                  businessID: widget.services.isEmpty
                                      ? null
                                      : widget
                                          .services[serviceIndex].business?.id,
                                  reviews: widget.services.isEmpty
                                      ? <ReviewModel>[]
                                      : widget.services[serviceIndex].business
                                              ?.reviews ??
                                          <ReviewModel>[]),
                              const SizedBox(height: 60)
                            ],
                          ),
                        )
                      ],
                    ),
                    if (widget.salon.phone != null)
                      SafeArea(
                          child: Container(
                        padding: const EdgeInsets.all(10),
                        color: Colors.white12,
                        child: GWidgetCallButtons(
                          phone: widget.salon.phone!,
                          height: 45,
                          id: -1,
                          isProp: false,
                          saveLeads: false,
                          onBook: () {
                            if (App.userModel.token == null) {
                              Navigator.pushNamed(context, LoginScr.route);
                              return;
                            }
                            if (pickedDate == null) {
                              App.snackBar(
                                  body: S.of(context).appointment_is_required,
                                  isSucess: false);
                            } else {
                              setState(() {
                                isBookInfo = true;
                              });
                            }
                          },
                        ),
                      ))
                  ],
                ),
              ));
  }
}
