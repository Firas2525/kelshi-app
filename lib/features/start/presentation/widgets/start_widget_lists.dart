import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/healthcare/presentation/screens/clinic_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/pharmacy_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/widgets/clinics_widgets/clinic_details.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home_service/presentation/widgets/hs_providers_widgets/hs_provider_widget_card.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/salon/presentation/widgets/salon_widget_card.dart';
import 'package:super_app/features/start/presentation/widgets/hs_start_listing_card.dart';
import 'package:super_app/features/start/presentation/widgets/property_start_card.dart';
import 'package:super_app/features/start/presentation/widgets/salon_start_widget_card.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_functions/g_fun_phone.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/general_widgets/g_widget_navi_bottom.dart';
import '../../../../core/network/local_shared.dart';
import '../../../../core/utils/app_api.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../cars/domain/usecases/inquiry_car_uc.dart';
import '../../../cars/presentation/controller/cars_bloc.dart';
import '../../../cars/presentation/screens/cars_detail_scr.dart';
import '../../../cars/presentation/screens/cars_scr.dart';
import '../../../cars/presentation/widgets/car_widget_card.dart';
import '../../../healthcare/data/models/clinic_model.dart';
import '../../../healthcare/presentation/widgets/clinics_widgets/clinic_bottom.dart';
import '../../../healthcare/presentation/widgets/clinics_widgets/clinic_top.dart';
import '../../../healthcare/presentation/widgets/clinics_widgets/row_image_text_clinic_card.dart';
import '../../../home/domain/usecases/save_item_uc.dart';
import '../../../home/presentation/controller/home_bloc.dart';
import '../../../home/presentation/screens/home_scr.dart';
import '../../../home_service/presentation/screens/hs_categories_scr.dart';
import '../../../products/presentation/screens/object_detail_screen.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_video.dart';
import '../../../profile/domain/usecases/save_leads_uc.dart';
import '../../../profile/presentation/controller/profile_bloc.dart';
import '../../../property/presentation/widgets/property_card/property_widget_card.dart';
import '../../../salon/presentation/screens/salon_detail_scr.dart';
import '../../../save/domain/usecases/save_car_uc.dart';
import '../../../save/domain/usecases/save_prop_uc.dart';
import '../../../save/presentation/controller/save_bloc.dart';
import 'car_start_listing_card.dart';
import 'healthcare_start_details.dart';

class StartWidgetLists extends StatelessWidget {
  const StartWidgetLists({super.key,
    required this.propList,
    required this.salons,
    required this.cars,
    required this.clinics,
    required this.pharmacies,
    required this.hServices});

  final List<PropModel> propList;
  final List<SalonModel> salons;
  final List<CarModel> cars;
  final List<ClinicModel> clinics;
  final List<PharmacyModel> pharmacies;
  final List<GModelService> hServices;

  @override
  Widget build(BuildContext context) {
    List healthcareItems=[];
    healthcareItems.addAll(clinics);
    healthcareItems.addAll(pharmacies);

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
      ),
      child: Column(
        children: [
          _SeeAllWidget(
              text: S
                  .of(context)
                  .Properties, onSeeAllPressed: () async {}),
          SizedBox(height: 10),
          SizedBox(
            height: 370,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: propList.length,
              itemBuilder: (context, index) {
                return SizedBox(
                    width: 250,
                    child: PropertyStartCard(prop: propList[index]));
              },
            ),
          ),
          GestureDetector(
            onTap: () async {
              ObjectType objectType = ObjectType.property;
              await Navigator.of(context).push(MaterialPageRoute(
                builder: (context) =>
                    HomeScr(
                      index: 0,
                    ),
              ));
            },
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black.withOpacity(0.1),
                  border: Border.all(color: Colors.white.withOpacity(0.2))),
              height: 60,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                        S.of(context).seeAllProperties,

                        style: AppFontStyle(
                            fontSize: 14,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w400)
                            .getFontStyle()),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 20,
                      color: AppColors.primary,
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          _SeeAllWidget(
              text: S
                  .of(context)
                  .Salons, onSeeAllPressed: () async {}),
          SizedBox(height: 10),
          SizedBox(
            height: 360,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: salons.length,
              itemBuilder: (context, index) {
                return SizedBox(
                    width: 250,
                    child: SalonStartWidgetCard(salon: salons[index]));
              },
            ),
          ),
          GestureDetector(
            onTap: () async {
              await Navigator.of(context).push(MaterialPageRoute(
                builder: (context) =>
                    HomeScr(
                      index: 2,
                    ),
              ));
            },
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black.withOpacity(0.1),
                  border: Border.all(color: Colors.white.withOpacity(0.2))),
              height: 60,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(  S.of(context).seeAllSalons,
                        style: AppFontStyle(
                            fontSize: 14,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w400)
                            .getFontStyle()),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 20,
                      color: AppColors.primary,
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          _SeeAllWidget(text: S
              .of(context)
              .cars, onSeeAllPressed: () async {}),
          SizedBox(height: 10),
          SizedBox(
            height: 330,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: cars.length,
              itemBuilder: (context, index) {
                return SizedBox(
                    width: 250,
                    child: CarStartListingCard(
                      width: 250,
                      carModel: cars[index],
                    ));
              },
            ),
          ),
          GestureDetector(
            onTap: () async {
              await Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => CarsScr(),
              ));
            },
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black.withOpacity(0.1),
                  border: Border.all(color: Colors.white.withOpacity(0.2))),
              height: 60,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(  S.of(context).seeAllCars,
                        style: AppFontStyle(
                            fontSize: 14,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w400)
                            .getFontStyle()),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 20,
                      color: AppColors.primary,
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          _SeeAllWidget(
              text: S
                  .of(context)
                  .healthcare, onSeeAllPressed: () async {}),
          SizedBox(height: 10),
          SizedBox(
            height: 330,
            child:healthcareItems.length==0?
            Center(child: CircularProgressIndicator(color: AppColors.primary,)) :ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount:healthcareItems.length>5?5: healthcareItems.length,
              itemBuilder: (context, index) {
                return SizedBox(
                    width: 250,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: GestureDetector(
                        onTap: () {
                          healthcareItems[index] is ClinicModel?
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => ClinicInfoScr(
                                id: int.parse(
                                  healthcareItems[index].id.toString(),
                                ),
                                clinic: null,
                              )))

                              :  Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) {
                              return PharmacyInfoScr(id: healthcareItems[index].id,);
                            },
                          ));
                        },
                        child: HealthcareStartDetails(
                          clinic:healthcareItems[index] is ClinicModel?
                        healthcareItems[index]:null,
                          pharmacy:healthcareItems[index] is PharmacyModel?
                        healthcareItems[index]:null,
                          fromSearch: true,
                        ),
                      ),
                    ));
              },
            ),
          ),
          SizedBox(
            height: 20,
          ),
          GestureDetector(
            onTap: () async {
              await Navigator.of(context).push(MaterialPageRoute(
                builder: (context) =>
                    HomeScr(
                      index: 4,
                    ),
              ));
            },
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black.withOpacity(0.1),
                  border: Border.all(color: Colors.white.withOpacity(0.2))),
              height: 60,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(  S.of(context).see_all_healthcare ,
                        style: AppFontStyle(
                            fontSize: 14,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w400)
                            .getFontStyle()),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 20,
                      color: AppColors.primary,
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          _SeeAllWidget(
              text: S
                  .of(context)
                  .home_services, onSeeAllPressed: () async {}),
          SizedBox(height: 10),
          SizedBox(
            height: 320,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: hServices.length,
              itemBuilder: (context, index) {
                return SizedBox(
                    width: 250,
                    child: HsStartListingCard(homeServiceModel: hServices[index]));
              },
            ),
          ),
          GestureDetector(
            onTap: () async {
              await Navigator
                  .of(context)
                  .push(
                  MaterialPageRoute(
                    builder:
                        (context) =>
                        HsCategoriesScr(),
                  ));
            },
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black.withOpacity(0.1),
                  border: Border.all(color: Colors.white.withOpacity(0.2))),
              height: 60,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(  S.of(context).seeAllHomeServices,
                        style: AppFontStyle(
                            fontSize: 14,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w400)
                            .getFontStyle()),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 20,
                      color: AppColors.primary,
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _SeeAllWidget extends StatelessWidget {
  const _SeeAllWidget({required this.text, required this.onSeeAllPressed});

  final String text;
  final Function() onSeeAllPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: AppFontStyle(fontSize: 18).getFontStyle()),
        /* GestureDetector(
          onTap: onSeeAllPressed,
          child: Row(
            children: [
              Text(S.of(context).SeeAll,
                  style: AppFontStyle(fontSize: 14, fontWeight: FontWeight.w400)
                      .getFontStyle()),
              Icon(
                Icons.arrow_forward_ios,
                size: 20,
              )
            ],
          ),
        )*/
      ],
    );
  }
}
