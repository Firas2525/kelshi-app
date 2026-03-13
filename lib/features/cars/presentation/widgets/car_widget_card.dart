import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/cars/presentation/screens/cars_detail_scr.dart';

import '../../../../app.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../property/presentation/widgets/property_card/prop_card_widget_buttons.dart';
import '../../domain/usecases/inquiry_car_uc.dart';
import '../controller/cars_bloc.dart';
import 'car_widget_save_icon.dart';

class CarListingCard extends StatelessWidget {
  const CarListingCard({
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

    return InkWell(
      onTap: () async {
        await Navigator.pushNamed(context, CarsDetailScr.route,
            arguments: CarsDetailArgu(carModel: carModel).toArgu());
      },
      child: Container(
        margin: EdgeInsets.all(15),
        // width: width,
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
                AspectRatio(
                  aspectRatio: 1.8,
                  child: carModel.images?.firstOrNull?.image != null
                      ? NetworkImageWithFallback(
                      imageUrl:carModel.images!.first.image!,
                          fit: BoxFit.cover,
                    defaultImg: ImgAsset.carDefaultImage,   )
                      : Icon(Icons.car_crash),
                ),
                Positioned(
                    top: 10,
                    right: 10,
                    child: CarWidgetSaveIcon(carID: carModel.id ?? -1)),
              ],
            ),

            // Body
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      '${carModel.make?.name ?? ''} ${carModel.model?.name ?? ''}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFontStyle(fontWeight: FontWeight.w800)
                          .getFontStyle()),
                  const SizedBox(height: 4),
                 /* Text(carModel.price ?? 'Not defined',
                      style: AppFontStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary)
                          .getFontStyle()),*/
                  // Specs (2x2)
                  GridView.count(
                    padding: EdgeInsets.zero,
                    crossAxisCount: 2, // 2 items in each row
                    mainAxisSpacing: 0,
                    crossAxisSpacing: 5,
                    childAspectRatio:
                        6.5, // wider “pill”; tweak 3.2–4.2 as needed
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      Text(carModel.price ?? 'Not defined',
                          style: AppFontStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary)
                              .getFontStyle()),
                      Text(carModel.condition??"",
                          style: AppFontStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary)
                              .getFontStyle()),
                    ],
                  ),
                  GridView.count(
                    padding: EdgeInsets.zero,
                    crossAxisCount: 2, // 2 items in each row
                    mainAxisSpacing: 0,
                    crossAxisSpacing: 5,
                    childAspectRatio:
                        4.4, // wider “pill”; tweak 3.2–4.2 as needed
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      _spec(Icons.speed, carModel.mileage?.toString() ?? ''),
                      _spec(Icons.settings, carModel.transmission ?? ''),
                      _spec(Icons.ev_station, carModel.fuelType ?? ''),
                      _spec(
                          Icons.location_on, carModel.business?.address ?? ''),
                    ],
                  )
                ],
              ),
            ),

            // Button
            PropCardWidgetButtons(
                id: -1,
                saveLeads: false,
                height: 40,

                phone: carModel.business?.phone ?? ''),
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
            text,
            style: AppFontStyle().getFontStyle(),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
