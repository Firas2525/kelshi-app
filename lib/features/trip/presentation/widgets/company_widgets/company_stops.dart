import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../healthcare/presentation/screens/clinic_info_scr.dart';
import '../../../data/models/company_model.dart';

class CompanyStops extends StatelessWidget {
  const CompanyStops({super.key, required this.company});

  final CompanyModel company;

  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(S.of(context).Stop,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
              overflow: TextOverflow.ellipsis,
            )),
        SizedBox(
          height: 10,
        ),
        if(company.stops.isEmpty)
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(S.of(context).noItems,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: isLight ? Colors.black.withOpacity(0.6) : Colors.white.withOpacity(0.6) ),
          overflow: TextOverflow.ellipsis,
                  )),
        for (int index = 0; index < company.stops.length; index++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(
                  height: 5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                        width: 20,
                        child: Divider(
                          color: Color(0xffA5A5A5),
                          height: 5,
                          thickness: 1,
                        )),
                    CircleAvatar(
                      backgroundColor: Color(0xffA5A5A5),
                      radius: 4,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        company.stops[index].name,
                        style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffA5A5A5)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(
                      width: 30,
                    ),
                    Row(
                      children: [
                        Text(
                          "",
                          style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w400,
                              color: Colors.white.withOpacity(0.6)),
                          overflow: TextOverflow.ellipsis,
                        ), /*
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                Text(
                                                  "6:30 pM",
                                                  style: TextStyle(
                                                      fontSize: 12.5,
                                                      fontWeight: FontWeight.w400,
                                                      color: Colors.white),
                                                  overflow: TextOverflow.ellipsis,
                                                ),*/
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
        SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
