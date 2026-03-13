import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_divider.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/features/profile/domain/usecases/update_user_uc.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_locale.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/profile_model/profile_model.dart';
import '../profile_widgets/profile_widget_card.dart';

class PiWidgetBody extends StatelessWidget {
  const PiWidgetBody(
      {super.key,
      required this.onPassNext,
      required this.profileModel,
      required this.isUpdateUser,
      required this.isLoading});
  final Function() onPassNext;
  final ProfileModel profileModel;
  final bool isLoading;
  final Function() isUpdateUser;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    return ListView(
      children: [
        Align(
          alignment: Alignment.center,
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 59,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 58.5,
                    backgroundColor: isLight
                        ? Colors.white
                        : Theme.of(context).scaffoldBackgroundColor,
                    backgroundImage: profileModel.image == null
                        ? null
                        : NetworkImage(profileModel.image!),
                    child: isLoading
                        ? GWidgetLoadingCircle(color: AppColors.primary)
                        : profileModel.image == null
                            ? Image.asset(
                                ImgAsset.profileIconActive,
                                width: 60,
                                color:
                                    isLight ? AppColors.primary : Colors.white,
                              )
                            : null,
                  ),
                ),
              ),
              InkWell(
                onTap: () async {
                  ImagePicker imagePicker = ImagePicker();
                  final data =
                      await imagePicker.pickImage(source: ImageSource.gallery);
                  if (data != null) {
                    context.read<ProfileBloc>().add(UpdateUserEvent(
                        updateUserParameters: UpdateUserParameters(
                            email: profileModel.email ?? '',
                            name: profileModel.name ?? '',
                            phone: profileModel.phone ?? '',
                            cityId: profileModel.city?.id?.toString() ?? '0',
                            languageId:
                                profileModel.languageId?.id?.toString() ?? '0',
                            imagePath: data.path)));
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.5),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.edit_note_rounded,
                      color: Colors.black,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        SizedBox(height: 25),
        Stack(
          alignment: langCode == 'ar' ? Alignment.topLeft : Alignment.topRight,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: isLight ? Colors.white : Colors.white12,
                  border: Border.all(
                    color: Colors.white30,
                  )),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleValuePi(
                      title: S.of(context).UserName,
                      value: profileModel.name ?? ''),
                  GWidgetDivider(height: 50),
                  TitleValuePi(
                      title: S.of(context).MobileNumber,
                      value: profileModel.phone ?? ''),
                  GWidgetDivider(height: 50),
                  TitleValuePi(
                      title: S.of(context).Email,
                      value: profileModel.email ?? ''),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: GWidgetButton(
                backgroundColor: AppColors.primary,
                text: S.of(context).Edit,
                padding: 0,
                heigth: 40,
                width: 90,
                onPressed: isUpdateUser,
              ),
            )
          ],
        ),
        // GWidgetTxtField(hintTxt: 'User Name'),
        // SizedBox(height: 15),
        // GWidgetTxtField(hintTxt: 'Mobile Number'),
        // SizedBox(height: 15),
        // GWidgetTxtField(hintTxt: 'Email'),
        SizedBox(height: 18),
        Divider(
          color: Colors.white24,
        ),
        SizedBox(height: 18),
        ProfileWidgetCard(
          text: S.of(context).ChangePassword,
          imgPath: ImgAsset.lock,
          onNavi: onPassNext,
        ),
        SizedBox(height: 25),
        // GWidgetButton(
        //     backgroundColor: AppColors.primary,
        //     onPressed: () async {},
        //     text: 'Save',
        //     raduis: 40,
        //     padding: 5)
      ],
    );
  }
}

class TitleValuePi extends StatelessWidget {
  const TitleValuePi({super.key, required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppFontStyle(fontSize: 16, fontWeight: FontWeight.w600)
              .getFontStyle(),
        ),
        SizedBox(height: 5),
        Text(
          value,
          style: AppFontStyle(
                  color: isLight ? Colors.black45 : Colors.white60,
                  fontSize: 14)
              .getFontStyle(),
        )
      ],
    );
  }
}
