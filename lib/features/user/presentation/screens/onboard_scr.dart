import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/core/network/local_shared.dart';
import 'package:super_app/core/utils/assets_manager.dart';

import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../generated/l10n.dart';
import '../widgets/user_widget_onboard.dart';
import 'welcome_scr.dart';

int currentPage = 0;

class OnboardScr extends StatefulWidget {
  const OnboardScr({super.key});
  static const route = '/OnboardScr';

  @override
  State<OnboardScr> createState() => _OnboardScrState();
}

class _OnboardScrState extends State<OnboardScr> {
  @override
  void initState() {
    LocalShared.setOnBoarding();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List _screens = [
      {
        'image': ImgAsset.on1,
        'text': S.of(context).on1Title,
        'unsertext': S.of(context).on1Desc
      },
      {
        'image': ImgAsset.on2,
        'text': S.of(context).on2Title,
        'unsertext': S.of(context).on2Desc
      },
      {
        'image': ImgAsset.on3,
        'text': S.of(context).on3Title,
        'unsertext': S.of(context).on3Desc
      },
      {
        'image': ImgAsset.on4,
        'text': S.of(context).on4Title,
        'unsertext': S.of(context).on4Desc
      } ,
      {
        'image': ImgAsset.on5,
        'text': S.of(context).on5Title,
        'unsertext': S.of(context).on5Desc
      } ,
      {
        'image': ImgAsset.on6,
        'text': S.of(context).on6Title,
        'unsertext': S.of(context).on6Desc
      }
    ];
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
          Container(
          decoration: BoxDecoration(
          image: DecorationImage(
          image: AssetImage(_screens[currentPage]['image']),
            fit: BoxFit.cover))),
            /*  Container(
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(_screens[currentPage]['image']),
                        fit: BoxFit.cover)),
              ),
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8)
                ], stops: [
                  0.4,
                  1.0
                ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
              ),
              Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(S.of(context).FindYourNextHome,
                        style: GoogleFonts.roboto(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 25)),
                    SizedBox(height: 15),
                    Text(S.of(context).FindYourNextHomeDesc,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.roboto(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontWeight: FontWeight.w400,
                            fontSize: 14)),
                    SizedBox(height: 25),
                    GWidgetButton(
                        backgroundColor: Colors.white,
                        width: double.infinity,
                        raduis: 50,
                        padding: 0,
                        fontSize: 19,
                        widget: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(S.of(context).GetStarted,
                                style: GoogleFonts.roboto(
                                    color: Colors.black,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(width: 10),
                            Icon(
                              Icons.arrow_forward_outlined,
                              color: Colors.black,
                              size: 29,
                            )
                          ],
                        ),
                        onPressed: () async {
                          await Navigator.pushReplacementNamed(
                              context, WelcomeScr.route);
                        }),
                    SizedBox(height: 40),
                  ],
                ),
              )*/
              UserWidgetOnboard(
                text: _screens[currentPage]['text'],
                underText: _screens[currentPage]['unsertext'],
                onNext: () async {
                  if (currentPage < 5) {
                    setState(() {
                      currentPage += 1;
                    });
                  } else {
                    await Navigator.pushReplacementNamed(
                        context, WelcomeScr.route);
                  }
                },
                onPrev: () {
                  if (currentPage > 0) {
                    setState(() {
                      currentPage -= 1;
                    });
                  }
                },
                currentPage: currentPage,
              )

            ],
          ),
        ),
      ),
    );
  }
}
