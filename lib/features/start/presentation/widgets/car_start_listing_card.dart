import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/presentation/screens/clinic_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/widgets/clinics_widgets/clinic_details.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/salon/presentation/widgets/salon_widget_card.dart';
import 'package:super_app/features/start/presentation/widgets/property_start_card.dart';
import 'package:super_app/features/start/presentation/widgets/salon_start_widget_card.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_functions/g_fun_phone.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/general_widgets/g_widget_navi_bottom.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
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
import '../../../home/presentation/screens/home_scr.dart';
import '../../../products/presentation/screens/object_detail_screen.dart';
import '../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_video.dart';
import '../../../profile/domain/usecases/save_leads_uc.dart';
import '../../../profile/presentation/controller/profile_bloc.dart';
import '../../../property/presentation/widgets/property_card/property_widget_card.dart';
import '../../../salon/presentation/screens/salon_detail_scr.dart';
import '../../../save/domain/usecases/save_car_uc.dart';
import '../../../save/domain/usecases/save_prop_uc.dart';
import '../../../save/presentation/controller/save_bloc.dart';
import '../../../user/presentation/screens/login_scr.dart';

class CarStartListingCard extends StatelessWidget {
  const CarStartListingCard({
    super.key,
    this.width = 340,
    required this.carModel,
  });
  final CarModel carModel;
  final double width;
  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    const radius = 16.0;
    return GestureDetector(
      onTap: () async {
        await Navigator.pushNamed(context, CarsDetailScr.route,
            arguments: CarsDetailArgu(carModel: carModel).toArgu());
      },
      child: Container(
        margin: EdgeInsets.all(15),
        width: width,
        decoration: BoxDecoration(
          color: isLight ? Colors.white : Colors.white12,
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image + heart
            Stack(
              children: [

                Container(width: MediaQuery.of(context).size.width,
                  height: 140,
                  child: carModel.images?.firstOrNull?.image != null
                      ? NetworkImageWithFallback(imageUrl:carModel.images!.first.image!,
                      fit: BoxFit.cover,
                    defaultImg: ImgAsset.carDefaultImage,)
                      : Icon(Icons.car_crash),
                ),
                Positioned(
                    top: 10,
                    right: 10,
                    child: CarStartWidgetSaveIcon(carID: carModel.id ?? -1)),
                Positioned(
                  bottom: 8,
                  left: 4,
                  child: Container(
                      margin: EdgeInsets.only(left: 20),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: AppColors.primary),
                      padding: EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      child: Text(carModel.price!=null?
                      carModel.price.toString().replaceAll('&nbsp', ' ').replaceAll(';', '')  : 'Not defined',
                          style: AppFontStyle(
                              fontSize: 14,
                              color: isLight
                                  ? Colors.black.withValues(alpha: 0.5)
                                  : Colors.grey[400])
                              .getFontStyle(),
                          overflow: TextOverflow.ellipsis
                      )

                  ),
                ),
              ],
            ),

            // Body
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(flex: 2,
                          child: Text(
                          '${carModel.make?.name ?? ''} ${carModel.model?.name ?? ''}'.toString().
                          replaceAll('&nbsp', ' ').replaceAll(';', ''),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppFontStyle(fontWeight: FontWeight.w800)
                              .getFontStyle())),
                      Expanded(flex: 1,
                        child: Text(carModel.condition??"",
                            textAlign: TextAlign.end,
                            style: AppFontStyle(fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primary)
                                .getFontStyle()),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),

                  _spec(
                      Icons.location_on, carModel.business?.address ?? ''),
                  const SizedBox(height: 5),

                  _spec(Icons.speed, carModel.mileage?.toString() ?? ''),/*
                  const SizedBox(height: 5),
                  // Specs (2x2)
                  GridView.count(
                    crossAxisCount: 2, // 2 items in each row
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 20,
                    childAspectRatio:
                    3.6, // wider “pill”; tweak 3.2–4.2 as needed
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      _spec(Icons.settings, carModel.transmission ?? ''),
                      _spec(Icons.ev_station, carModel.fuelType ?? ''),
                    ],
                  )*/
                ],
              ),
            ),
            const Divider(height: 1), // Button
            Expanded(
              child: PropStartCardWidgetButtons(
                  id: -1,
                  saveLeads: false,
                  onPhone: () {
                    /*if (App.userModel.token != null) {
                      context.read<CarsBloc>().add(InquiryCarEvent(
                          inquiryCarParameters:
                          InquiryCarParameters(carID: carModel.id ?? -1)));
                    }*/
                  },
                  phone: carModel.business?.phone ?? ''),
            ),
          ],
        ),
      ),
    );
  }
  Widget _spec(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text.toString().replaceAll('&nbsp', ' ').replaceAll(';', ''),
            style: AppFontStyle().getFontStyle(),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class CarStartWidgetSaveIcon extends StatelessWidget {
  const CarStartWidgetSaveIcon({super.key, required this.carID});
  final int carID;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return BlocBuilder<SaveBloc, SaveState>(
      buildWhen: (previous, current) =>
      previous.saveCarRequestState != current.saveCarRequestState,
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(10),
          child: InkWell(
            onTap: () {
              if(App.userModel.token != null){
                context.read<SaveBloc>().add(SaveCarEvent(
                    saveCarParameters: SaveCarParameters(carID: carID)));
              }else{
                Navigator.pushNamed(context, LoginScr.route);
              }
            },
            child:  Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.8),
                      Colors.white.withOpacity(0.9),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),

                width: 30,height: 30,
                child:carID == state.saveCarID

                ? SizedBox(
                    width: 20,
                    height: 20,

                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: GWidgetLoadingCircle(
                          strokeWidth: 3,
                          color:AppColors.primary
                      ),
                    ))
                    : Icon(
                  Icons.bookmark_add_outlined,
                  size: 18,
                  color:state.carSaveList
                      .map((e) => e.id ?? 0)
                      .toList()
                      .contains(carID)
                      ?AppColors.primary:Colors.black,

                )),
          ),
        );
      },
    );
  }
}