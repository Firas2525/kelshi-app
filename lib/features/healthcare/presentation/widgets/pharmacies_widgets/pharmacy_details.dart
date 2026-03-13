import 'package:flutter/material.dart';
import 'package:super_app/features/healthcare/presentation/widgets/pharmacies_widgets/pharmacy_bottom.dart';
import 'package:super_app/features/healthcare/presentation/widgets/pharmacies_widgets/pharmacy_top.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../start/presentation/widgets/property_start_card.dart';
import '../../../data/models/pharmacy_model.dart';
import '../../screens/clinic_info_scr.dart';

class PharmacyDetails extends StatelessWidget {
  const PharmacyDetails({super.key, required this.pharmacy,  this.fromSearch=false});
  final PharmacyModel pharmacy;
  final bool fromSearch;
  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      margin:
      fromSearch ? EdgeInsets.only(right: 0) : EdgeInsets.only(right: 10),
      width: 198,
      decoration: BoxDecoration(
          color: isLight?Colors.white:cardColor,
          borderRadius: BorderRadius.circular(5),
          border:
              Border.all( width: fromSearch ? 0.93 : 0.5, color: borderPharColor.withOpacity(0.5))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PharmacyTop(fromSearch: fromSearch,pharmacy:pharmacy),
          PharmacyBottom(fromSearch: fromSearch,pharmacy:pharmacy),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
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
                      color:pharmacy
                          .avgRate==null?isLight
                          ? Colors
                          .black
                          .withOpacity(
                          0.6)
                          : Colors
                          .white
                          .withOpacity(
                          0.6):
                      double.parse(pharmacy
                          .avgRate['avg_rate']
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
                  pharmacy
                      .avgRate==null? "0":
                  first3Chars(pharmacy.avgRate['avg_rate'].toString())
                 ,
                  style: TextStyle( 
                    fontSize: 10,
                    fontWeight:
                    FontWeight.w400,
                    color: Colors.white
                        .withOpacity(
                        0.7),
                  ),
                ),
                Text(
                  " (${pharmacy.reviews.length})",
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
          ),
          SizedBox(height: 5,),
          PropStartCardWidgetButtons(
              id: -1,
              saveLeads: false,
              onPhone: () {},
              phone: pharmacy.phone),
        ],
      ),
    );
  }
}
