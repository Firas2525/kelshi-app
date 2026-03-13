import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/features/profile/data/models/profile_model/profile_model.dart';
import 'package:super_app/features/profile/presentation/widgets/personal_info_widgets/pi_widget_update_user.dart';

import '../../../../../core/general_widgets/g_widget_app_bar.dart';
import '../../../../../generated/l10n.dart';
import '../personal_info_widgets/pi_widget_body.dart';
import '../personal_info_widgets/pi_widget_pass.dart';

class PersonalInfoBody extends StatefulWidget {
  const PersonalInfoBody(
      {super.key, required this.profileModel, required this.isLoading});
  final ProfileModel profileModel;
  final bool isLoading;

  @override
  State<PersonalInfoBody> createState() => _PersonalInfoBodyState();
}

class _PersonalInfoBodyState extends State<PersonalInfoBody> {
  bool isPass = false;
  bool isUpdateUser = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (isPass) {
          setState(() {
            isPass = false;
          });
          return false;
        }
        if (isUpdateUser) {
          setState(() {
            isUpdateUser = false;
          });
          return false;
        }
        return true;
      },
      child: GWidgetLoading(
        isLoading: false,
        body: GWidgetAppBar(
          title: S.of(context).PersonalInformation,
          onBack: isUpdateUser
              ? () {
                  setState(() {
                    isUpdateUser = false;
                  });
                }
              : isPass
                  ? () {
                      setState(() {
                        isPass = false;
                      });
                    }
                  : null,
          widget: Padding(
            padding: const EdgeInsets.all(20),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: isUpdateUser
                  ? PiWidgetUpdateUser(
                      key: const ValueKey('updateuser'),
                      isLoading: widget.isLoading,
                      profileModel: widget.profileModel,
                      onSave: () {
                        setState(() {
                          isUpdateUser = false;
                        });
                      },
                    )
                  : isPass
                      ? PiWidgetPass(
                          key: const ValueKey('pass'),
                          isLoading: widget.isLoading,
                          onSave: () {
                            setState(() {
                              isPass = false;
                            });
                          },
                        )
                      : PiWidgetBody(
                          key: const ValueKey('body'),
                          profileModel: widget.profileModel,
                          isLoading: widget.isLoading,
                          isUpdateUser: () {
                            setState(() {
                              isUpdateUser = true;
                            });
                          },
                          onPassNext: () {
                            setState(() {
                              isPass = true;
                            });
                          },
                        ),
            ),
          ),
        ),
      ),
    );
  }
}
