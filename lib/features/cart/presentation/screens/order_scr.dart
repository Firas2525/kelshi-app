import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../generated/l10n.dart';
import '../../../profile/presentation/controller/profile_bloc.dart';
import '../../data/models/cart_model.dart';
import '../widgets/RequiredPrescriptionImage.dart';
import '../widgets/contact_details_widget.dart';
import '../widgets/pharmacy_order_product.dart';
import '../widgets/price_details_widget.dart';
import 'package:image_picker/image_picker.dart';

class OrderScr extends StatefulWidget {
  const OrderScr(
      {super.key,
      required this.cart,
      required this.name,
      required this.email,
      required this.street});

  final CartModel cart;
  final String name;
  final String email;
  final String street;

  @override
  State<OrderScr> createState() => _OrderScrState();
}

class _OrderScrState extends State<OrderScr> {
  final ImagePicker _picker = ImagePicker();
  List<Map<String, dynamic>> images = [];

  @override
  void initState() {
    context
        .read<ProfileBloc>()
        .add(GetCurrentUserEvent(noParameters: NoParameters()));
    for (int i = 0; i < widget.cart.cartItems.length; i++) {
      if (widget.cart.cartItems[i].options.requiredPrescriptionImage) {
        images.add({
          "rowId": widget.cart.cartItems[i].rowId,
          "name": widget.cart.cartItems[i].name,
          "imageFile": null,
        });
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return GWidgetAppBar(
        title: S.of(context).SummaryOrder,
        widget: ListView(
          children: [
            SizedBox(
              height: 5,
            ),
            for (int index = 0; index < widget.cart.cartItems.length; index++)
              Column(
                children: [
                  Padding(
                      padding:EdgeInsets.symmetric(horizontal: 10),
                      child: PharmacyOrderProduct(
                          product: widget.cart.cartItems[index])),
                  SizedBox(
                    height: 10,
                  )
                ],
              ),
            PriceDetailsWidget(cart: widget.cart),
            SizedBox(
              height: 10,
            ),
            RequiredPrescriptionImage(
              images: images,
            ),
            ContactDetailsWidget(
                name: widget.name,
                email: widget.email,
                street: widget.street,
                images: images),
          ],
        ));
  }

  Future<void> _pickImageForIndex(int index) async {
    try {
      final XFile? picked = await _picker.pickImage(
          source: ImageSource.gallery, imageQuality: 85);
      if (picked != null) {
        setState(() {
          images[index]['imageFile'] = picked;
        });
      }
    } catch (e) {
      print('$e');
    }
  }
}
