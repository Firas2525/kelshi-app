import 'package:flutter/material.dart';
import '../../../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../../../core/general_widgets/g_widget_map.dart';
import '../../../../../../generated/l10n.dart';
import '../../../../../filters/presentation/widgets/filt_widget_options.dart';
import '../../../../../property/data/models/prop_detail_model/agent.dart';
import '../../../../../property/data/models/prop_detail_model/company.dart';

class ObjDetailProperty extends StatelessWidget {
  const ObjDetailProperty(
      {super.key,
      this.agent,
      required this.features,
      this.company,
      this.lat,
      this.lan});
  final Agent? agent;
  final Company? company;
  final List<String> features;
  final String? lat;
  final String? lan;

  @override
  Widget build(BuildContext context) {
    // bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        if (features.isNotEmpty)
          FiltWidgetOptions(
            title: S.of(context).Features,
            texts: features,
            pickedIndex: -1,
            padding: 0,
            onPress: (index) {},
          ),
        GWidgetDivider(height: 29),
        if (lat != null && lan != null)
          Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: GWidgetMap(
                  latitude: double.parse(lat!), longitude: double.parse(lan!))),
        // if (agent != null || company != null)
        //   Column(
        //     children: [
        //       // GWidgetDivider(height: 30),
        //       Container(
        //           padding: EdgeInsets.all(10),
        //           decoration: BoxDecoration(
        //               border: Border.all(color: Colors.white38),
        //               color: isLight ? Colors.white : Colors.white24,
        //               borderRadius: BorderRadius.circular(10)),
        //           child: Column(
        //             children: [
        //               if (agent != null)
        //                 _agent(
        //                     agentName: S.of(context).AgentName,
        //                     onPressed: () async {
        //                       await Navigator.pushNamed(
        //                           context, AgentDetailScr.route,
        //                           arguments:
        //                               AgentDetailArgu(agent: agent!).toArgu());
        //                     },
        //                     iconData: Icons.person,
        //                     name: agent?.name,
        //                     radius: 29,
        //                     imagePath: agent?.image),
        //               if (company != null && agent != null)
        //                 SizedBox(height: 15),
        //               if (company != null)
        //                 _agent(
        //                     onPressed: () async {
        //                       await Navigator.pushNamed(
        //                           context, CompanyScr.route,
        //                           arguments:
        //                               CompanyArgu(company: company!).toArgu());
        //                     },
        //                     iconData: Icons.apartment,
        //                     name: company?.name,
        //                     radius: 24,
        //                     imagePath: company?.images?.firstOrNull,
        //                     agentName: S.of(context).AgentName)
        //             ],
        //           )),
        //       // SizedBox(height: 25),
        //       // GWidgetButton(
        //       //   backgroundColor: AppColors.primary,
        //       //   text:S.of(context).ShowPhoneNumber,
        //       //   raduis: 50,
        //       //   width: double.infinity,
        //       //   padding: 0,
        //       //   onPressed: () async {
        //       //     await showDialog(
        //       //       context: context,
        //       //       builder: (context) => AlertDialog(
        //       //         backgroundColor: Color(0XFFDEDEDE),
        //       //         content:
        //       //             ObjDWidgetPropAlert(phoneNumber: agent?.phone ?? ''),
        //       //       ),
        //       //     );
        //       //   },
        //       // )
        //     ],
        //   )
      ],
    );
  }
}

// Widget _agent(
//     {String? name,
//     String? imagePath,
//     required String agentName,
//     required IconData iconData,
//     required Function() onPressed,
//     double? radius}) {
//   bool isLight =
//       ThemeControllerProvider.of(App.scaffoldMessengerKey.currentContext!)
//           .isLight;
//   return InkWell(
//     onTap: onPressed,
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Row(
//           children: [
//             CircleAvatar(
//               backgroundColor: Colors.white38,
//               radius: radius ?? 26,
//               backgroundImage:
//                   imagePath == null ? null : NetworkImage(imagePath),
//               child: imagePath == null
//                   ? Icon(iconData,
//                       color: isLight ? AppColors.primary : Colors.white)
//                   : null,
//             ),
//             SizedBox(width: 10),
//             Text(name ?? agentName,
//                 style: AppFontStyle(fontSize: 14).getFontStyle())
//           ],
//         ),
//         Padding(
//             padding: EdgeInsets.only(right: 15),
//             child: Icon(Icons.arrow_forward,
//                 size: 26,
//                 color: ThemeControllerProvider.of(
//                             App.scaffoldMessengerKey.currentContext!)
//                         .isLight
//                     ? Colors.black
//                     : Colors.white))
//       ],
//     ),
//   );
// }
