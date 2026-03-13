import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/features/cart/data/models/cart_model.dart';
import '../../../../app.dart';
import '../../../../generated/l10n.dart';
import '../widgets/delivery_textfield.dart';
import '../widgets/feild_title_widget.dart';
import 'order_scr.dart';

class DeliveryInfScr extends StatefulWidget {
  const DeliveryInfScr({super.key, required this.cart});

  final CartModel cart;

  @override
  State<DeliveryInfScr> createState() => _DeliveryInfScrState();
}

class _DeliveryInfScrState extends State<DeliveryInfScr> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController streetController = TextEditingController();

  @override
  void initState() {
    final user = App.userModel.user;
    if(user!=null){
      nameController.text=user.name.toString();
      emailController.text=user.email.toString();
      streetController.text=user.city!.name.toString();}
    super.initState();
  }
  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return GWidgetAppBar(
        title: S.of(context).DeliveryInformation,
        widget: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: ListView(
            children: [
              Text(
                S.of(context).DeliveryInformation,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isLight?Colors.black:Colors.white),
              ),
              SizedBox(
                height: 10,
              ),
              FeildTitleWidget(
                text: S.of(context).name,
              ),
              SizedBox(
                height: 5,
              ),
              DeliveryTextField(
                hintText: S.of(context).name,
                length: 1,
                controller: nameController,
              ),
              SizedBox(
                height: 10,
              ),
              FeildTitleWidget(
                text: S.of(context).Email,
              ),
              SizedBox(
                height: 5,
              ),
              DeliveryTextField(
                hintText: S.of(context).Email,
                length: 1,
                controller: emailController,
              ),
              SizedBox(
                height: 10,
              ),
              FeildTitleWidget(
                text: S.of(context).street,
              ),
              SizedBox(
                height: 5,
              ),
              DeliveryTextField(
                hintText: S.of(context).street,
                length: 1,
                controller: streetController,
              ),
              SizedBox(
                height: 30,
              ),
              GWidgetButton(
                backgroundColor: AppColors.primary,
                onPressed: () {
                  if (nameController.text == "" ||
                      emailController.text == "" ||
                      streetController.text == "") {
                    App.snackBar(
                        body: S.of(context).pleaseDontLeaveAnyFieldEmpty,
                        isSucess: false);
                  } else {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return OrderScr(
                          cart: widget.cart,
                          name: nameController.text,
                          email: emailController.text,
                          street: streetController.text,
                        );
                      },
                    ));
                  }
                },
                text: S.of(context).Next,
                raduis: 85,
              )
            ],
          ),
        ));
  }
}
