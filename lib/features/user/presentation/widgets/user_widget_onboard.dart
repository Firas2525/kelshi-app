import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../generated/l10n.dart';
import '../screens/welcome_scr.dart';

class UserWidgetOnboard extends StatelessWidget {
  const UserWidgetOnboard(
      {super.key,
      required this.text,
      required this.underText,
      required this.currentPage,
      required this.onNext,
      required this.onPrev});

  final String text;
  final String underText;
  final int currentPage;
  final Function() onNext;
  final Function() onPrev;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [

          SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                CustomPageIndicator(
                  currentPage: currentPage,
                  totalPages: 6,
                ),

                SizedBox(height: 25),
                Text(text,
                    style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 25)),
                SizedBox(height: 15),
                Text(underText,
                    style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 14)),
              ],
            ),
          ),
          SizedBox(height: 25),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GWidgetButton(
                  backgroundColor: Colors.white,
                  width: 400,
                  raduis: 50,
                  padding: 0,
                  fontSize: 19,
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                          currentPage == 3
                              ? S.of(context).GetStarted
                              : S.of(context).Next,
                          style: GoogleFonts.roboto(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.bold)),
                     
                    ],
                  ),
                  onPressed: onNext),
              SizedBox(height: 20),
              InkWell(
                onTap: () async {
                  await Navigator.pushReplacementNamed(
                      context, WelcomeScr.route);
                },
                child: Text(S.of(context).skip,
                    style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15)),
              ),
              Row(
                children: [
                 /* if (currentPage > 0)
                    InkWell(
                      onTap: onPrev,
                      child: CircleAvatar(
                        backgroundColor: Colors.grey.withValues(alpha: 0.4),
                        child: Icon(Icons.arrow_back, color: Colors.black),
                      ),
                    ),*/
                  SizedBox(width: 10),
                ],
              )
            ],
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class CustomPageIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  const CustomPageIndicator({
    super.key,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (index) {
        final bool isActive = index == currentPage;

        return AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: isActive ? 50 : 10,
          height: 10,
          margin: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.grey.shade600,
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }
}
