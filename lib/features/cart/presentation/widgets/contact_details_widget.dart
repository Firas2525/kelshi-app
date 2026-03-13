import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/cart/domain/usecases/cart_checkout_uc.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../generated/l10n.dart';
import '../../../healthcare/presentation/screens/clinic_info_scr.dart';
import '../../../profile/presentation/controller/profile_bloc.dart';
import '../controller/cart_bloc.dart';

class ContactDetailsWidget extends StatelessWidget {
  const ContactDetailsWidget(
      {super.key,
      required this.name,
      required this.email,
      required this.street,
      required this.images});

  final String name;
  final String email;
  final String street;
  final List<Map<String, dynamic>> images;

  @override
  Widget build(BuildContext context) {
    final profile =
        context.select((ProfileBloc bloc) => bloc.state.profileModel);
    final userLat = double.tryParse(profile.lat ?? '');
    final userLng = double.tryParse(profile.lng ?? '');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10,
          ),
          Divider(
            color: borderPharColor.withOpacity(0.5),
          ),
          /*SizedBox(
            height: 10,
          ),
          Text( S.of(context).name
         ,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.white.withOpacity(0.6)),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            name,
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            S.of(context).Email,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.white.withOpacity(0.6)),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            email,
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white),
          ),
          SizedBox(
            height: 10,
          ),
          Text( S.of(context).street
           ,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.white.withOpacity(0.6)),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            street,
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white),
          ),*/
          SizedBox(
            height: 20,
          ),
          GWidgetButton(
            width: 500,
            backgroundColor: AppColors.primary,
            onPressed: () {
              if (images
                  .where((element) => element['imageFile'] == null)
                  .isNotEmpty) {
                App.snackBar(
                    body: S.of(context).pleaseUploadPrescriptionImage , isSucess: false);
              } else {
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
                context.read<CartBloc>().add(CartCheckoutEvent(
                    CartCheckoutParameters(
                        lng: "$userLng",
                        lat: "$userLat",
                        billingAddressEmail: email,
                        images: images,
                        billingAddressStreet: street,
                        billingAddressName: name)));
              }
            },
            text: S.of(context).OrderNow,
            raduis: 85,
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
