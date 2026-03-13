import 'package:flutter/material.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_app_bar.dart';
import '../../../../core/general_widgets/g_widget_search_txt_field.dart';
import '../../../../generated/l10n.dart';
import '../widgets/clinics_widgets/clinic_details.dart';
import 'clinic_info_scr.dart';

Color borderPharColor = Color(0xff979797);
Color cardColor = Color(0xff181A20);

class ClinicFromSearchScr extends StatefulWidget {
  const ClinicFromSearchScr({super.key});

  @override
  State<ClinicFromSearchScr> createState() => _ClinicFromSearchScrState();
}

class _ClinicFromSearchScrState extends State<ClinicFromSearchScr> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(
        body:  GWidgetAppBar(
        title:  S.of(context).ClinicType,
    widget:ListView.separated(
      itemCount: 6,
      padding: EdgeInsets.symmetric(vertical: 20,horizontal: 20),
      separatorBuilder:(context, index) => SizedBox(height: 10,),
      itemBuilder: (context, index) {
      return index==0?
      Column(
        children: [
          GWidgetSearchTxtField(
            openDrawer: () {},
            showFilters: false,
            controller: searchController,
            onSubmitted: (key) {

            },
          ),
        SizedBox(height: 20,),/*
        Container(
            width: MediaQuery.of(context).size.width,
            child: GestureDetector(
        onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
                builder: (context) {
                  return ClinicsInfoScr();
                },
              ));
        },child:ClinicDetails(fromSearch: true, clinic: null,)))*/
      ],):Container();
    //  ClinicDetails(fromSearch: true, clinic: null,);
    },

    )));
  }
}
