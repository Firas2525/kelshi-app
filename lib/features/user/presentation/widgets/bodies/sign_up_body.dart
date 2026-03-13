import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/general_widgets/g_widget_drop_down.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import 'package:super_app/features/user/domain/usecases/register_uc.dart';
import 'package:super_app/features/user/presentation/controller/user_bloc.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../generated/l10n.dart';
import '../user_widget_auth.dart';
import '../user_widget_auth_bottom.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody(
      {super.key, required this.isCityLoading, required this.isUserLoading});
  final bool isUserLoading;
  final bool isCityLoading;

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  ImagePicker imagePicker = ImagePicker();
  XFile? image;

  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController fullName = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confPassword = TextEditingController();
  CityModel? cityPicked;

  @override
  void initState() {
    super.initState();
    context.read<UserBloc>().add(GetCitiesEvent(noParameters: NoParameters()));
  }

  getProfImage() async {
    image = await imagePicker.pickImage(source: ImageSource.gallery);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return UserWidgetAuth(
        title: S.of(context).CreateAccount,
        body: Expanded(
            child: SingleChildScrollView(
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                // Stack(
                //   alignment: Alignment.bottomRight,
                //   children: [
                //     InkWell(
                //       onTap: () async {
                //         await getProfImage();
                //       },
                //       child: CircleAvatar(
                //         backgroundImage:
                //             image != null ? FileImage(File(image!.path)) : null,
                //         backgroundColor: Colors.white
                //             .withValues(alpha: AppColors.isLight ? 1 : 0.28),
                //         radius: 50,
                //         child: Icon(
                //           Icons.camera_alt,
                //           color: AppColors.isLight ? Colors.grey : Colors.white,
                //           size: 45,
                //         ),
                //       ),
                //     ),
                //     InkWell(
                //       onTap: () {
                //         setState(() {
                //           image = null;
                //         });
                //       },
                //       child: Container(
                //         decoration: BoxDecoration(
                //           shape: BoxShape.circle,
                //           boxShadow: [
                //             BoxShadow(
                //               color: Colors.black.withValues(alpha: 0.1),
                //               spreadRadius: 1,
                //               blurRadius: 5,
                //               offset: Offset(0, 2),
                //             ),
                //           ],
                //         ),
                //         child: CircleAvatar(
                //           backgroundColor: Colors.white
                //               .withValues(alpha: AppColors.isLight ? 1 : 0.28),
                //           radius: 15,
                //           child: Icon(
                //             Icons.delete,
                //             color: AppColors.isLight ? Colors.grey : Colors.white,
                //             size: 15,
                //           ),
                //         ),
                //       ),
                //     ),
                //   ],
                // ),

                GWidgetTxtField(
                  hintTxt: S.of(context).EnterYourEmail,
                  title: S.of(context).Email,
                  controller: email,
                ),
                const SizedBox(height: 16),
                GWidgetTxtField(
                  hintTxt: S.of(context).EnterYourMobileNumber,
                  title: S.of(context).MobileNumber,
                  controller: phone,
                  isDigitsOnly: true,
                ),
                const SizedBox(height: 16),
                GWidgetTxtField(
                  title: S.of(context).FullName,
                  hintTxt: S.of(context).EnterYourFullName,
                  controller: fullName,
                ),
                const SizedBox(height: 16),
                GWidgetTxtField(
                  title: S.of(context).Password,
                  hintTxt: S.of(context).EnterYourPassword,
                  controller: password,
                  isPassword: true,
                ),
                const SizedBox(height: 16),
                GWidgetTxtField(
                  hintTxt: S.of(context).EnterYourPassword,
                  title: S.of(context).ConfirmPassword,
                  controller: confPassword,
                  isPassword: true,
                ),
                const SizedBox(height: 16),
                GWidgetLoading(
                    isLoading: widget.isCityLoading,
                    body: GWidgetDropDown(
                      title: S.of(context).City,
                      hint: S.of(context).EnterYourCity,
                      items: App.cities.map((e) => e.name ?? '').toList(),
                      selectedItem: cityPicked?.name,
                      onChanged: (value) {
                        int index = App.cities
                            .map((e) => e.name ?? '')
                            .toList()
                            .indexWhere((element) => element == value);
                        setState(() {
                          cityPicked = App.cities[index];
                        });
                      },
                    )),
                const SizedBox(height: 30),
                GWidgetButton(
                    backgroundColor: AppColors.primary,
                    colorText: Colors.white,
                    text: S.of(context).CreateAccount,
                    width: double.infinity,
                    fontSize: 19,
                    isLoading: widget.isUserLoading,
                    onPressed: () {
                      if (email.text.isEmpty) {
                        App.snackBar(
                            body: S.of(context).EmailRequired, isSucess: false);
                        return;
                      }
                      if (phone.text.isEmpty) {
                        App.snackBar(
                            body: S.of(context).MobileNumberRequired,
                            isSucess: false);
                        return;
                      }
                      if (fullName.text.isEmpty) {
                        App.snackBar(
                            body: S.of(context).FullNameRequired,
                            isSucess: false);
                        return;
                      }
                      if (password.text.isEmpty) {
                        App.snackBar(
                            body: S.of(context).PasswordRequired,
                            isSucess: false);
                        return;
                      }
                      if (confPassword.text.isEmpty) {
                        App.snackBar(
                            body: S.of(context).ConfirmNewPasswordRequired,
                            isSucess: false);
                        return;
                      }
                      if (password.text != confPassword.text) {
                        App.snackBar(
                            body: S.of(context).PasswordsDontMatch,
                            isSucess: false);
                        return;
                      }
                      if (cityPicked == null) {
                        App.snackBar(
                            body: S.of(context).CityRequired, isSucess: false);
                        return;
                      }
                      context.read<UserBloc>().add(RegisterEvent(
                          registerParameters: RegisterParameters(
                              email: email.text,
                              name: fullName.text,
                              phone: phone.text,
                              cityID: cityPicked!.id!,
                              image: image?.path,
                              password: password.text,
                              confPassword: confPassword.text)));
                    }),
                const SizedBox(height: 40),
                UserWidgetAuthBottom(isLogin: false)
              ],
            ),
          ),
        )));
  }
}
