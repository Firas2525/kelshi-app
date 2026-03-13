import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/user/presentation/screens/sign_up_scr.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_app_bar_icon.dart';
import '../../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../../core/network/local_shared.dart';
import '../../../../../core/usecase/base_use_case.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../user/data/models/user_model/user_model.dart';
import '../../../../user/presentation/screens/login_scr.dart';
import '../../../../user/presentation/screens/welcome_scr.dart';
import '../../../data/models/profile_model/profile_model.dart';
import '../../controller/profile_bloc.dart';
import '../../screens/help_scr.dart';
import '../../screens/personal_info_scr.dart';
import '../../screens/settings_screen.dart';
import '../profile_widgets/profile_widget_settings.dart';
import '../profile_widgets/profile_widget_card.dart';
import '../profile_widgets/profile_widget_top_auth.dart';

class ProfileBody extends StatefulWidget {
  const ProfileBody(
      {super.key, required this.isLoading, required this.profileModel});
  final bool isLoading;
  final ProfileModel profileModel;

  @override
  State<ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {
  bool isLang = false;
  bool isColorSystem = false;

  @override
  void initState() {
    if (widget.profileModel.id == null && App.userModel.token != null) {
      context
          .read<ProfileBloc>()
          .add(GetCurrentUserEvent(noParameters: NoParameters()));
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GWidgetAppBarIcon(
        imgAsset: ImgAsset.profileIconActive,
        networkImg: widget.profileModel.image,
        title: Expanded(
          child: App.userModel.token == null
              ? AuthHeaderButtons(
                  onLogin: () async {
                    await Navigator.pushNamed(context, LoginScr.route);
                  },
                  onSignup: () async {
                    await Navigator.pushNamed(context, SignUpScr.route);
                  },
                )
              : InkWell(
                  onTap: () async {
                    if (App.userModel.token == null) {
                      await Navigator.pushNamed(context, LoginScr.route);
                    } else {
                      await Navigator.pushNamed(context, PersonalInfoScr.route);
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              widget.profileModel.name ??
                                  S.of(context).UserName,
                              style: AppFontStyle(
                                      fontSize: 16, fontWeight: FontWeight.w500)
                                  .getFontStyle()),
                          Text(S.of(context).PersonalInformation,
                              style: AppFontStyle(
                                      color: isLight
                                          ? Colors.black54
                                          : Colors.white54,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w300)
                                  .getFontStyle())
                        ],
                      ),
                      Icon(Icons.arrow_forward_outlined,
                          color: ThemeControllerProvider.of(
                                      App.scaffoldMessengerKey.currentContext!)
                                  .isLight
                              ? Colors.black
                              : Colors.white,
                          size: 25)
                    ],
                  ),
                ),
        ),
        body: GWidgetLoading(
          isLoading: widget.isLoading,
          body: Container(
            padding: EdgeInsets.only(left: 20, right: 20, bottom: 20),
            child: ListView(
              children: [
                SizedBox(height: 20),
                if (App.userModel.token != null)
                  ProfileWidgetCard(
                      text: S.of(context).settings,
                      imgPath: ImgAsset.settings,
                      onNavi: () async => await Navigator.pushNamed(
                          context, SettingsScr.route)),
                if (App.userModel.token == null) ProfileWidgetSettings(),
                SizedBox(height: 10),
                ProfileWidgetCard(
                    text: S.of(context).NeedHelp,
                    imgPath: ImgAsset.profileTechnial,
                    onNavi: () async =>
                        await Navigator.pushNamed(context, HelpScr.route)),
                SizedBox(height: 10),
                if (App.userModel.token != null)
                  ProfileWidgetCard(
                      text: S.of(context).LogOut,
                      imgPath: ImgAsset.profileLogout,
                      onNavi: () async {
                        await LocalShared.logout();
                        App.userModel = UserModel();
                        await Navigator.pushNamedAndRemoveUntil(
                            context, WelcomeScr.route, (route) => false);
                      }),
              ],
            ),
          ),
        ));
  }
}
