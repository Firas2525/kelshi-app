import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/search/presentation/screens/search_scr.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_locale.dart';
import '../../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../../core/general_widgets/g_widget_search_txt_field.dart';
import '../../../../../core/general_widgets/g_widget_services_pick.dart';
import '../../../../../core/params/params_model.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../cart/presentation/controller/cart_bloc.dart';
import '../../../../cart/presentation/screens/cart_scr.dart';
import '../../../../healthcare/domain/usecases/get_clinics_uc.dart';
import '../../../../healthcare/domain/usecases/get_doctors.dart';
import '../../../../healthcare/domain/usecases/get_doctors_and_nurses.dart';
import '../../../../healthcare/domain/usecases/get_hospital_uc.dart';
import '../../../../healthcare/domain/usecases/get_laboratory_uc.dart';
import '../../../../healthcare/domain/usecases/get_nurses.dart';
import '../../../../healthcare/domain/usecases/get_pharmacies_uc.dart';
import '../../../../healthcare/domain/usecases/get_radiology_uc.dart';
import '../../../../healthcare/presentation/controller/healthcare_bloc.dart';
import '../../../../user/presentation/screens/login_scr.dart';

class HomeWidgetTop extends StatelessWidget {
  const HomeWidgetTop({
    super.key,
    required this.chosenIndex,
    required this.onPress,
    required this.onDrawer,
    required this.isList,
    required this.title,
    required this.onBack,
  });

  final int chosenIndex;
  final Function(int index) onPress;
  final String title;
  final bool isList;

  final Function() onDrawer;
  final Function() onBack;

  @override
  Widget build(BuildContext context) {
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    List<Map> texts = [
      {
        'text': S.of(context).Properties,
        'icon': ImgAsset.propertiesIcon,
        'background': ImgAsset.propertiesBackground
      },
      {
        'text': S.of(context).transport,
        'icon': ImgAsset.transportIcon,
        'background': ImgAsset.transportBackground
      },
      {
        'text': S.of(context).Salons,
        'icon': ImgAsset.salonsIcon,
        'background': ImgAsset.salonsBackground
      },
      {
        'text': S.of(context).cars,
        'icon': ImgAsset.carIcon,
        'background': ImgAsset.salonsBackground
      },
      {
        'text': S.of(context).Pharmacies,
        'icon': ImgAsset.pharmaciesIcon,
        'background': ImgAsset.pharmaciesBackground
      },
      // {
      //   'head': S.of(context).MedicineAtYourDoorstep,
      //   'text1': S.of(context).PharmaciesOnDuty,
      //   'text2': S.of(context).PharmaciesNearYou,
      //   'background': ImgAsset.pharmaciesBackground
      // },
      // {
      //   'head': S.of(context).BookYourDoctorInSeconds,
      //   'text1': S.of(context).TopRatedClinics,
      //   'text2': S.of(context).ClinicsNearYou,
      //   'background': ImgAsset.clinicsBackground
      // },
    ];
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Stack(
      alignment: Alignment.center,
      children: [
        if (!isList)
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: 210,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(texts[chosenIndex]['background']),
                        fit: BoxFit.cover)),
              ),
              Container(
                width: double.infinity,
                height: 210,
                color: Colors.black.withValues(alpha: 0.29),
              )
            ],
          ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              if (isList)
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                          left: 20, right: 20, top: 25, bottom: 22),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          /*
                          InkWell(
                              onTap: onBack,
                              child: Icon(Icons.arrow_back,
                                  color: isLight ? Colors.black : Colors.white,
                                  size: 25)),*/
                          Text(title,
                              style: AppFontStyle(
                                      fontWeight: FontWeight.bold, fontSize: 15)
                                  .getFontStyle()),
                          //   SizedBox()
                        ],
                      ),
                    ),
                    GWidgetDivider(height: 10),
                    SizedBox(
                      height: 20,
                    )
                  ],
                ),
              if (chosenIndex == 0)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          child: CircleAvatar(
                              radius: 20,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.2),
                              child: Icon(Icons.arrow_back,
                                  color: isLight ? Colors.black : Colors.white,
                                  size: 28)),
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: GWidgetSearchTxtField(
                            openDrawer: onDrawer,
                            onPressed: () async {
                              await Navigator.pushNamed(
                                  context, SearchScr.route,
                                  arguments: SearchArgu(
                                          objectType: ObjectType.property)
                                      .toArgu());
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    if (!isList)
                      Text(S.of(context).PropertiesNearYou,
                          style: AppFontStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)
                              .getFontStyle()),
                  ],
                ),
              if (chosenIndex == 1)
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      GestureDetector(
                        child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.white.withOpacity(0.2),
                            child: Icon(Icons.arrow_back,
                                color: isLight ? Colors.black : Colors.white,
                                size: 28)),
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Text(S.of(context).tripSuitableForYou,
                          style: AppFontStyle(
                                  color:
                                      AppColors.primary.withValues(alpha: 0.8),
                                  fontSize: 12.9,
                                  fontWeight: FontWeight.w500)
                              .getFontStyle()),
                      SizedBox(height: 15),
                      Text(S.of(context).findYourNextTrip,
                          style: AppFontStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold)
                              .getFontStyle()),
                    ],
                  ),
                ),
              if (chosenIndex == 2)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                            onTap: onBack,
                            child: CircleAvatar(
                                radius: 20,
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.2),
                                child: Icon(Icons.arrow_back,
                                    color:
                                        isLight ? Colors.black : Colors.white,
                                    size: 28))),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: GWidgetSearchTxtField(
                            openDrawer: onDrawer,
                            onPressed: () async {
                              await Navigator.pushNamed(
                                  context, SearchScr.route,
                                  arguments:
                                      SearchArgu(objectType: ObjectType.salon)
                                          .toArgu());
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    if (!isList)
                      Text(S.of(context).BeautyJustATapAway,
                          style: AppFontStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)
                              .getFontStyle()),
                  ],
                ),
              chosenIndex == 4
                  ? Row(
                      children: [
                        GestureDetector(
                            child: CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.white.withOpacity(0.2),
                                child: Icon(Icons.arrow_back,
                                    color: isLight
                                        ? AppColors.primary
                                        : Colors.white,
                                    size: 28)),
                            onTap: () {
                              onBack;
                              if (context
                                      .read<HealthcareBloc>()
                                      .state
                                      .healthcareType ==
                                  null) {
                                Navigator.of(context).pop();
                              } else {
                                context.read<HealthcareBloc>().add(
                                    GetPharmaciesEvent(
                                        getPharmaciesParameters:
                                            GetPharmaciesParameters(
                                                paramsModel: ParamsModel(
                                                    isEnd: false, page: 1))));
                                context.read<HealthcareBloc>().add(
                                    GetClinicsEvent(
                                        getClinicsParameters:
                                            GetClinicsParameters(
                                                paramsModel: ParamsModel(
                                                    isEnd: false, page: 1))));
                                context.read<HealthcareBloc>().add(
                                    GetDoctorsEvent(
                                        getDoctorsParameters:
                                            GetDoctorsParameters(
                                                paramsModel: ParamsModel(
                                                    isEnd: false, page: 1))));
                                context.read<HealthcareBloc>().add(
                                    GetNursesEvent(
                                        getNursesParameters:
                                            GetNursesParameters(
                                                paramsModel: ParamsModel(
                                                    isEnd: false, page: 1))));
                                context.read<HealthcareBloc>().add(
                                    GetHospitalsEvent(
                                        getHospitalsParameters:
                                            GetHospitalsParameters(
                                                paramsModel: ParamsModel(
                                                    isEnd: false, page: 1))));
                                context.read<HealthcareBloc>().add(GetLaboratoriesEvent(
                                    getLaboratoryParameters: GetLaboratoryParameters(
                                        paramsModel:
                                        ParamsModel(isEnd: false, page: 1))));
                                context.read<HealthcareBloc>().add(GetRadiologiesEvent(
                                    getRadiologyParameters: GetRadiologyParameters(
                                        paramsModel:
                                        ParamsModel(isEnd: false, page: 1))));
                              }
                            }),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: GWidgetSearchTxtField(
                            openDrawer: onDrawer,
                            onPressed: () async {
                              await Navigator.pushNamed(
                                  context, SearchScr.route,
                                  arguments: SearchArgu(
                                          objectType: ObjectType.healthcare)
                                      .toArgu());
                            },
                          ),
                        ),
                        SizedBox(width: 10),
                        /*
                        GestureDetector(
                          onTap: () {
                            App.userModel.token != null
                                ? Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) {
                                      return CartScr();
                                    },
                                  ))
                                : Navigator.pushNamed(context, LoginScr.route);
                          },
                          child: BlocBuilder<CartBloc, CartState>(
                            builder: (context, state) {
                              return Stack(
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(
                                        right: langCode == "ar" ? 0 : 5,
                                        left: langCode == "ar" ? 5 : 0),
                                    width: 30,
                                    child: Image.asset(
                                      ImgAsset.cartIcon,
                                      color: isLight ? AppColors.primary : null,
                                      width: 34,
                                      height: 34,
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child: CircleAvatar(
                                      radius: 9,
                                      backgroundColor: AppColors.primary,
                                      child: Center(
                                        child: Text(
                                          "${state.cartContent.cartItems.length}",
                                          style: TextStyle(
                                              color: Colors.white, fontSize: 8),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              );
                            },
                          ),
                        ),*/
                      ],
                    )
                  : Container(),
              chosenIndex == 4 ? SizedBox(height: 10) : Container(),
              // if (!isList)
              //   GWidgetServicesPick(
              //       texts: texts, onPress: onPress, chosenIndex: chosenIndex),
            ],
          ),
        ),
      ],
    );
  }
}
