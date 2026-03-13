import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/cars/domain/usecases/inquiry_car_uc.dart';
import 'package:super_app/features/cars/presentation/controller/cars_bloc.dart';
import 'package:super_app/features/start/domain/usecases/get_business_by_id_uc.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../core/general_widgets/g_widget_map.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../generated/l10n.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_des.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_images.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_title.dart';
import '../../../property/presentation/widgets/property_card/prop_card_widget_buttons.dart';
import '../widgets/cars_detail_widget_spec.dart';

class CarsDetailScr extends StatefulWidget {
  const CarsDetailScr({super.key});

  static const String route = '/CarsDetailScr';

  @override
  State<CarsDetailScr> createState() => _CarsDetailScrState();
}

class _CarsDetailScrState extends State<CarsDetailScr> {
  final ScrollController scrollController = ScrollController();

  final GlobalKey _detailsKey = GlobalKey();

  Future<void> _scrollToDetails() async {
    final ctx = _detailsKey.currentContext;
    if (ctx == null) return;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
      alignment: 0.0, // 0.0 = top, 1.0 = bottom
      alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
    );
  }

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    CarsDetailArgu carsDetailArgu = CarsDetailArgu(carModel: CarModel());
    if (data != null) {
      carsDetailArgu = CarsDetailArgu.fromArgu(data);
    }
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocProvider(
          create: (context) => sl<CarsBloc>(),
          child: BlocBuilder<CarsBloc, CarsState>(builder: (context, state) {
            if (state.carByIdRequestState == RequestState.loaded) {
              carsDetailArgu.carModel = state.car ?? carsDetailArgu.carModel;
            }
            if (carsDetailArgu.carModel == null && state.car == null) {
              context.read<CarsBloc>().add(GetCarByIdEvent(
                  getBusinessByIdParameters: GetBusinessByIdParameters(
                      id: carsDetailArgu.id.toString(), type: "car")));
              return Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              );
            } else {
              return Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  ListView(
                    controller: scrollController,
                    children: [
                      ObjDWidgetImages(
                          images: carsDetailArgu.carModel!.images
                                  ?.map((e) => e.image ?? '')
                                  .toList() ??
                              [],
                          objectType: ObjectType.salon),
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ObjDWidgetTitle(

                                onCurrencyChanged: () => null,
                                onClickLocation: _scrollToDetails,
                                title:
                                    '${carsDetailArgu.carModel!.make?.name ?? ''} ${carsDetailArgu.carModel!.model?.name ?? ''}',
                                price: '${carsDetailArgu.carModel!.price}',
                                location: carsDetailArgu
                                        .carModel!.business?.address ??
                                    '',
                                condition:carsDetailArgu.carModel?.condition
                            ),
                            ObjDWidgetDes(
                                description: (carsDetailArgu
                                            .carModel?.description?.isEmpty ??
                                        true)
                                    ? S.of(context).no_description_yet
                                    : carsDetailArgu.carModel!.description!),
                            SizedBox(height: 10),
                            CarSpecsGrid(
                              carModel: carsDetailArgu.carModel!,
                            ),
                            SizedBox(height: 20),
                            Text(S.of(context).seller_information,
                                style: AppFontStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)
                                    .getFontStyle()),
                            Container(
                                margin: EdgeInsets.only(top: 15),
                                decoration: BoxDecoration(
                                  color:
                                      isLight ? Colors.white : Colors.white12,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: (isLight
                                            ? Colors.white
                                            : Colors.white12)
                                        .withValues(alpha: 0.25),
                                    width: 1,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.04),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 12),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 28,
                                      backgroundImage: NetworkImage(
                                          carsDetailArgu
                                                  .carModel!.business?.logo ??
                                              ''),
                                    ),
                                    SizedBox(width: 8),
                                    Expanded(
                                        child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                            carsDetailArgu
                                                    .carModel!.business?.name ??
                                                '',
                                            style: AppFontStyle(
                                                    fontWeight: FontWeight.w900,
                                                    fontSize: 15)
                                                .getFontStyle()),
                                        SizedBox(height: 4),
                                        Text(
                                            carsDetailArgu.carModel!.business
                                                    ?.description ??
                                                '',
                                            style: AppFontStyle(
                                                    fontWeight: FontWeight.w400,
                                                    color: isLight
                                                        ? Colors.black
                                                            .withOpacity(0.6)
                                                        : Colors.white
                                                            .withOpacity(0.6),
                                                    fontSize: 12)
                                                .getFontStyle())
                                      ],
                                    ))
                                  ],
                                )),
                            SizedBox(height: 10),
                            GWidgetDivider(height: 29),
                            GWidgetMap(
                                key: _detailsKey,
                                latitude: double.parse(
                                    carsDetailArgu.carModel!.business?.lat ??
                                        '0'),
                                longitude: double.parse(
                                    carsDetailArgu.carModel!.business?.lng ??
                                        '0')),
                            SizedBox(height: 60),
                          ],
                        ),
                      )
                    ],
                  ),
                  SafeArea(
                    child: PropCardWidgetButtons(
                        id: -1,
                        saveLeads: false,
                        height: 50,
                        phone: carsDetailArgu.carModel!.business?.phone ?? ''),
                  )
                ],
              );
            }
          })),
    );
  }
}

class CarsDetailArgu {
  CarModel? carModel;
  final int? id;

  CarsDetailArgu({this.carModel, this.id});

  Map<String, dynamic> toArgu() => {'carModel': carModel, 'id': id};

  factory CarsDetailArgu.fromArgu(Map<String, dynamic> argu) {
    return CarsDetailArgu(carModel: argu['carModel'], id: argu['id']);
  }
}
