import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marquee/marquee.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_uc.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_healthcare.dart';
import 'package:super_app/features/healthcare/presentation/screens/clinic_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/pharmacy_info_scr.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_salons_uc.dart';
import 'package:super_app/features/home/presentation/controller/home_bloc.dart';
import 'package:super_app/features/home_service/domain/usecases/get_services_uc.dart';
import 'package:super_app/features/home_service/presentation/screens/hs_categories_scr.dart';
import 'package:super_app/features/home_service/presentation/screens/hs_providers_scr.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/save/presentation/controller/save_bloc.dart';
import 'package:super_app/features/start/data/models/start_model.dart';
import 'package:super_app/features/start/presentation/controller/start_bloc.dart';
import 'package:super_app/features/start/presentation/screens/provider.dart';
import 'package:super_app/features/user/presentation/controller/user_bloc.dart';
import '../../../../app.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../configs/app_locale.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/params/params_model.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../cars/presentation/screens/cars_detail_scr.dart';
import '../../../cars/presentation/screens/cars_scr.dart';
import 'package:super_app/features/search/presentation/screens/search_scr.dart';
import '../../../home/presentation/screens/home_scr.dart';
import '../../../products/presentation/screens/object_detail_screen.dart';
import '../../../salon/presentation/screens/salon_detail_scr.dart';
import '../screens/start_filters_scr.dart';
import 'start_widget_lists.dart';
import 'start_widget_services.dart';
import 'start_widget_top.dart';

class StartBody extends StatefulWidget {
  const StartBody({super.key,
    required this.startData,
    required this.propList,
    required this.salonList,
    required this.carList,
    required this.clinicsList,
    required this.pharmaciesList,
    required this.hsList});

  final List<PropModel> propList;
  final List<SalonModel> salonList;
  final List<CarModel> carList;
  final List<ClinicModel> clinicsList;
  final List<PharmacyModel> pharmaciesList;
  final StartModel? startData;
  final List<GModelService> hsList;

  @override
  State<StartBody> createState() => _StartBodyState();
}

class _StartBodyState extends State<StartBody> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  ObjectType? selectedObjectType;

  @override
  void initState() {
    context.read<UserBloc>().add(GetCitiesEvent(noParameters: NoParameters()));
    context.read<StartBloc>().add(GetStartEvent());
    context.read<StartBloc>().add(GetStartPropListEvent(
        getPropParamters:
        GetPropParamters(paramsModel: ParamsModel(isEnd: false, page: 1))));
    context.read<StartBloc>().add(GetStartSalonListEvent(
        getSalonsParameters: GetSalonsParameters(
            paramsModel: context
                .read<HomeBloc>()
                .state
                .salonParamsModel)));
    context
        .read<StartBloc>()
        .add(GetStartCarsListEvent(getCarsParameters: GetCarsParameters()));
    context.read<StartBloc>().add(GetHomeServicesEvent(
        getHomeServicesParameters: GetHomeServicesParameters(page: 1)));
    if (App.userModel.token != null) {
      context
          .read<ProfileBloc>()
          .add(GetCurrentUserEvent(noParameters: NoParameters()));
    }
    context.read<StartBloc>().add(
        GetHealthcareEvent(getHealthcareParameters: GetHealthcareParameters()));
    if (App.userModel.token != null) {
      context
          .read<HomeBloc>()
          .add(GetSaveItemsEvent(noParameters: NoParameters()));
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Map> data = [
      // Only include requested categories: properties, salon, cars, healthcare
      {
        'img': ImgAsset.propertiesBackground,
        'text': S
            .of(App.scaffoldMessengerKey.currentContext!)
            .Properties,
        'objectType': ObjectType.property,
      },
      {
        'img': ImgAsset.salonsBackground,
        'text': S
            .of(App.scaffoldMessengerKey.currentContext!)
            .Salons,
        'objectType': ObjectType.salon,
      },
      {
        'img': ImgAsset.carBackground,
        'text': S
            .of(App.scaffoldMessengerKey.currentContext!)
            .cars,
        'objectType': ObjectType.cars,
      },
      {
        'img': ImgAsset.pharmaciesBackground,
        'text': S
            .of(App.scaffoldMessengerKey.currentContext!)
            .healthcare,
        'objectType': ObjectType.healthcare,
      },
      {
        'img': ImgAsset.homeServicesBackground,
        'text': S
            .of(App.scaffoldMessengerKey.currentContext!)
            .home_services,
        'objectType': ObjectType.homeservices,
      }
    ];
    bool isLight = ThemeControllerProvider
        .of(context)
        .isLight;
    final localeController =
    LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;

    return Scaffold(
      key: _scaffoldKey,
      appBar: PreferredSize(
          preferredSize: Size.fromHeight(0),
          child: AppBar(backgroundColor: Color(0XFF2A2A2A))),
      /* endDrawer: Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        child: StartFiltersScr(),
      ),*/
      backgroundColor: Theme
          .of(context)
          .scaffoldBackgroundColor,
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 160),
            child:
            BlocBuilder<StartBloc, StartState>(builder: (context, state) {
              if (state.startRequestState == RequestState.loading) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                );
              } else if (state.startRequestState == RequestState.error) {
                return SizedBox();
              } else {
                return state.startData == null
                    ? Container()
                    : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        Container(
                          height: 180,
                          child: PageView.builder(
                              itemCount: widget.startData?.data.ads.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin:
                                  EdgeInsets.symmetric(horizontal: 20),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(25),
                                            image: DecorationImage(
                                                image: NetworkImage(widget
                                                    .startData!
                                                    .data
                                                    .ads[index]
                                                    .background
                                                    .toString()),
                                                fit: BoxFit.cover)),
                                      ),
                                      Container(
                                        height: 180,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(25),
                                            gradient: LinearGradient(colors: [
                                              langCode == "ar"
                                                  ? Colors.white
                                                  .withOpacity(0.6)
                                                  : AppColors.primary
                                                  .withOpacity(0.9),
                                              langCode == "ar"
                                                  ? AppColors.primary
                                                  .withOpacity(0.9)
                                                  : Colors.white
                                                  .withOpacity(0.6)
                                            ])),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 20,
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(
                                                left:
                                                langCode == "ar" ? 0 : 20,
                                                right: langCode == "ar"
                                                    ? 20
                                                    : 0),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(25),
                                              border: Border.all(
                                                  color: Colors.white
                                                      .withOpacity(0.3),
                                                  width: 0.8),
                                              gradient: LinearGradient(
                                                colors: [
                                                  Colors.white
                                                      .withOpacity(0.1),
                                                  Colors.white
                                                      .withOpacity(0.2),
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                              BorderRadius.circular(25),
                                              child: BackdropFilter(
                                                filter: ImageFilter.blur(
                                                    sigmaX: 10, sigmaY: 10),
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 10,
                                                      vertical: 7),
                                                  child: Row(
                                                    mainAxisSize:
                                                    MainAxisSize.min,
                                                    children: [
                                                      Icon(
                                                          Icons
                                                              .star_border_rounded,
                                                          color: Colors.white,
                                                          size: 16),
                                                      SizedBox(width: 5),
                                                      Text(
                                                        widget.startData!.data
                                                            .ads[index].title,
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          fontWeight:
                                                          FontWeight.w400,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left:
                                                langCode == "ar" ? 0 : 20,
                                                right: langCode == "ar"
                                                    ? 20
                                                    : 0),
                                            child: Text(
                                              widget.startData!.data
                                                  .ads[index].subtitle,
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.white,
                                              ),
                                            ),

                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left:
                                                langCode == "ar" ? 0 : 20,
                                                right: langCode == "ar"
                                                    ? 20
                                                    : 0),
                                            child: Text(
                                              widget.startData!.data
                                                  .ads[index].description
                                                  .toString()
                                                  .replaceAll('&nbsp', '')
                                                  .replaceAll('\n', ' ')
                                                  .replaceAll(';', ''),
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.white,

                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          widget.startData!.data.ads[index]
                                              .hasButton
                                              ? GestureDetector(
                                            onTap: () {
                                              widget
                                                  .startData!
                                                  .data
                                                  .ads[index]
                                                  .page ==
                                                  "Properties"
                                                  ? Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                    builder:
                                                        (context) =>
                                                        HomeScr(
                                                          index: 0,
                                                        ),
                                                  ))
                                                  : widget
                                                  .startData!
                                                  .data
                                                  .ads[
                                              index]
                                                  .page ==
                                                  "Salon"
                                                  ? Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                    builder:
                                                        (context) =>
                                                        HomeScr(
                                                          index: 2,
                                                        ),
                                                  ))
                                                  : widget.startData!.data
                                                  .ads[index].page ==
                                                  "Cars"
                                                  ? Navigator.of(
                                                  context)
                                                  .push(
                                                  MaterialPageRoute(
                                                    builder:
                                                        (context) =>
                                                        CarsScr(),
                                                  ))
                                                  : widget.startData!.data
                                                  .ads[index].page ==
                                                  "Specific_property"
                                                  ? Navigator.pushNamed(
                                                  context,
                                                  ObjectDetailScreen.route,
                                                  arguments: ObjectDetailArgu(
                                                      id: int.parse(widget
                                                          .startData!.data
                                                          .ads[index].linkId
                                                          .toString()),
                                                      objectType: ObjectType
                                                          .property).toArgu())
                                                  : widget.startData!.data
                                                  .ads[index].page ==
                                                  "Specific_salon"
                                                  ? Navigator.pushNamed(
                                                  context, SalonDetailScr.route,
                                                  arguments: SalonDetailArgu(
                                                      id: int.parse(widget
                                                          .startData!.data
                                                          .ads[index].linkId
                                                          .toString()))
                                                      .toArgu())
                                                  : widget.startData!.data
                                                  .ads[index].page ==
                                                  "Specific_car"
                                                  ? Navigator.pushNamed(
                                                  context, CarsDetailScr.route,
                                                  arguments: CarsDetailArgu(
                                                      id: int.parse(
                                                          widget.startData!.data
                                                              .ads[index].linkId
                                                              .toString()))
                                                      .toArgu())
                                                  : widget.startData!.data
                                                  .ads[index].page ==
                                                  "Specific_pharmacy"
                                                  ? Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          PharmacyInfoScr(
                                                              id: int.parse(
                                                                widget
                                                                    .startData!
                                                                    .data
                                                                    .ads[index]
                                                                    .linkId
                                                                    .toString(),
                                                              ))))
                                                  : widget.startData!.data
                                                  .ads[index].page ==
                                                  "Specific_Clinic"
                                                  ? Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          ClinicInfoScr(
                                                            id: int.parse(
                                                              widget.startData!
                                                                  .data
                                                                  .ads[index]
                                                                  .linkId
                                                                  .toString(),
                                                            ),
                                                            clinic: null,
                                                          )))
                                                  : Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        ProviderScr(
                                                          categories: widget
                                                              .startData!.data
                                                              .browseCategories
                                                              .categories,
                                                        ),
                                                  ));
                                            },
                                            child: Container(
                                              margin: EdgeInsets.only(
                                                  left: langCode == "ar"
                                                      ? 0
                                                      : 20,
                                                  right:
                                                  langCode == "ar"
                                                      ? 20
                                                      : 0),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius
                                                      .circular(15),
                                                  border: Border.all(
                                                      color: Colors
                                                          .white
                                                          .withOpacity(
                                                          0.3),
                                                      width: 0.8),
                                                  color: Colors.white),
                                              padding:
                                              EdgeInsets.symmetric(
                                                  vertical: 8,
                                                  horizontal: 15),
                                              child: Row(
                                                mainAxisSize:
                                                MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    "${widget.startData!.data
                                                        .ads[index]
                                                        .buttonTitle}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                      FontWeight
                                                          .w400,
                                                      color: AppColors
                                                          .primary,
                                                    ),
                                                  ),
                                                  SizedBox(width: 5),
                                                  Icon(
                                                      Icons
                                                          .arrow_forward,
                                                      color: AppColors
                                                          .primary,
                                                      size: 16),
                                                ],
                                              ),
                                            ),
                                          )
                                              : Container(),
                                        ],
                                      )
                                    ],
                                  ),
                                );
                              }),
                        ),
                        SizedBox(height: 25),
                        Padding(
                          padding: EdgeInsets.only(
                              left: langCode == "ar" ? 0 : 20,
                              right: langCode == "ar" ? 20 : 0),
                          child: Text(
                            S
                                .of(context)
                                .trendingNow,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: isLight ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          height: 160,
                          child: ListView.separated(
                            padding: EdgeInsets.only(
                                left: langCode == "ar" ? 10 : 20,
                                right: langCode == "ar" ? 20 : 10),
                            scrollDirection: Axis.horizontal,
                            separatorBuilder: (context, index) =>
                                SizedBox(
                                  width: 15,
                                ),
                            itemCount: state.startData!.data.trendingNow
                                .categories.length,
                            itemBuilder: (context, index) {
                              return Container(
                                height: 160,
                                width: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  gradient: LinearGradient(colors: [
                                    Color(int.parse(state.startData!.data
                                        .trendingNow.categories[index].bg
                                        .replaceRange(0, 1, "0xff")))
                                        .withOpacity(0.8),
                                    Color(int.parse(state.startData!.data
                                        .trendingNow.categories[index].bg
                                        .replaceRange(0, 1, "0xff"))),
                                  ]),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 20,
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(
                                          left: langCode == "ar" ? 0 : 20,
                                          right: langCode == "ar" ? 20 : 0),
                                      height: 50,
                                      width: 50,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.circular(10),
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white.withOpacity(0.1),
                                            Colors.white.withOpacity(0.2),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                      ),
                                      child: Center(
                                          child: Image(
                                            image: CachedNetworkImageProvider(
                                              state.startData!.data.trendingNow
                                                  .categories[index].icon,
                                            ),
                                            color: Colors.white,
                                          )),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: langCode == "ar" ? 0 : 20,
                                          right: langCode == "ar" ? 20 : 0),
                                      child: Text(
                                        state.startData!.data.trendingNow
                                            .categories[index].name,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color:
                                          Colors.white.withOpacity(0.6),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: langCode == "ar" ? 0 : 20,
                                          right: langCode == "ar" ? 20 : 0),
                                      child: Text(
                                        "${state.startData!.data.trendingNow
                                            .categories[index].value}",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                S
                                    .of(context)
                                    .browseCategories,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w400,
                                  color:
                                  isLight ? Colors.black : Colors.white,
                                ),
                              ),
                              /* Text(
                              "View All",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: AppColors.primary,
                              ),
                            ),*/
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Container(
                          height: 240,
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: GridView.builder(
                            itemCount: 6,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10),
                            itemBuilder: (context, index) {
                              return state.startData!.data.browseCategories
                                  .categories.length <
                                  index
                                  ? Container()
                                  : GestureDetector(
                                onTap: () async {
                                  index == 0
                                      ? await Navigator.of(context)
                                      .push(MaterialPageRoute(
                                    builder: (context) =>
                                        HomeScr(
                                          index: 0,
                                        ),
                                  ))
                                      : index == 1
                                      ? await Navigator.of(context)
                                      .push(MaterialPageRoute(
                                    builder: (context) =>
                                        HomeScr(
                                          index: 4,
                                        ),
                                  ))
                                      : index == 2
                                      ? await Navigator.of(
                                      context)
                                      .push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            HomeScr(
                                              index: 1,
                                            ),
                                      ))
                                      : index == 3
                                      ? await Navigator.of(
                                      context)
                                      .push(
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                            HomeScr(
                                              index: 2,
                                            ),
                                      ))
                                      : index == 4
                                      ? await Navigator
                                      .of(
                                      context)
                                      .push(
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                            CarsScr(),
                                      ))
                                      : await Navigator
                                      .of(
                                      context)
                                      .push(
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                            HsCategoriesScr(),
                                      ));
                                },
                                child: Container(
                                  height: 120,
                                  width: 120,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: AssetImage(index == 0
                                          ? ImgAsset.start0
                                          : index == 1
                                          ? ImgAsset.start1
                                          : index == 2
                                          ? ImgAsset.start2
                                          : index == 3
                                          ? ImgAsset.start3
                                          : index == 4
                                          ? ImgAsset
                                          .start4
                                          : ImgAsset
                                          .start5)
                                      /* CachedNetworkImageProvider(
                                            state.startData!.data.browseCategories.categories[index].bg,
                                          )*/

                                      ,
                                    ),
                                    borderRadius:
                                    BorderRadius.circular(10),
                                  ),
                                  child: Stack(
                                    alignment: Alignment.bottomLeft,
                                    children: [
                                      // Gradient overlay
                                      Container(
                                        width: double.infinity,
                                        height: 60,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          gradient: LinearGradient(
                                            begin:
                                            Alignment.bottomCenter,
                                            end: Alignment.topCenter,
                                            colors: [
                                              Colors.black
                                                  .withOpacity(0.8),
                                              Colors.transparent,


                                            ],
                                          ),
                                        ),
                                      ),

                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 10),

                                          /// -------- Icon ----------
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.end,
                                            children: [
                                              Container(
                                                margin: EdgeInsets.only(
                                                  left: langCode == "ar"
                                                      ? 10
                                                      : 0,
                                                  right:
                                                  langCode == "ar"
                                                      ? 0
                                                      : 10,
                                                ),
                                                height: 30,
                                                width: 30,
                                                decoration:
                                                BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius
                                                      .circular(10),
                                                  gradient:
                                                  LinearGradient(
                                                    colors: [
                                                      Colors.white
                                                          .withOpacity(
                                                          0.8),
                                                      Colors.white
                                                          .withOpacity(
                                                          0.9),
                                                    ],
                                                    begin: Alignment
                                                        .topLeft,
                                                    end: Alignment
                                                        .bottomRight,
                                                  ),
                                                ),
                                                child: Center(
                                                  child: Image(
                                                    image: AssetImage(index == 0
                                                        ? ImgAsset
                                                        .propertiesStartIcon
                                                        : index == 1
                                                        ? ImgAsset
                                                        .healthcareStartIcon
                                                        : index == 2
                                                        ? ImgAsset
                                                        .tripsStartIcon
                                                        : index == 3
                                                        ? ImgAsset
                                                        .salonStartIcon
                                                        : index == 4
                                                        ? ImgAsset
                                                        .carStartIcon
                                                        : ImgAsset
                                                        .serviceStartIcon),
                                                    color: AppColors
                                                        .primary,
                                                    height: 20,
                                                    width: 20,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          /// -------- Name & Ads ----------
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.end,
                                              crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .start,
                                              children: [
                                                Padding(
                                                  padding:
                                                  EdgeInsets.only(
                                                    left:
                                                    langCode == "ar"
                                                        ? 0
                                                        : 6.5,
                                                    right:
                                                    langCode == "ar"
                                                        ? 6.5
                                                        : 0,
                                                  ),
                                                  child:
                                                  _CategoryNameMarquee(
                                                    text: state
                                                        .startData!
                                                        .data
                                                        .browseCategories
                                                        .categories[
                                                    index]
                                                        .name,
                                                  ),
                                                ),
                                                const SizedBox(
                                                    height: 2),
                                                Padding(
                                                  padding:
                                                  EdgeInsets.only(
                                                    left:
                                                    langCode == "ar"
                                                        ? 0
                                                        : 6.5,
                                                    right:
                                                    langCode == "ar"
                                                        ? 6.5
                                                        : 0,
                                                  ),
                                                  child: Text(
                                                    "${state.startData!.data
                                                        .browseCategories
                                                        .categories[index]
                                                        .value} "
                                                        "${S
                                                        .of(context)
                                                        .ads}",
                                                    style: AppFontStyle(
                                                      fontSize: 12,
                                                      color: Colors
                                                          .white
                                                          .withOpacity(
                                                          0.6),
                                                      fontWeight:
                                                      FontWeight
                                                          .w600,
                                                    ).getFontStyle(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          const SizedBox(height: 10),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        // StartWidgetServices(),
                        SizedBox(height: 10),
                        StartWidgetLists(
                            propList: widget.propList.length > 5
                                ? widget.propList.sublist(5)
                                : widget.propList,
                            salons: widget.salonList.length > 5
                                ? widget.salonList.sublist(5)
                                : widget.salonList,
                            cars: widget.carList.length > 5
                                ? widget.carList.sublist(5)
                                : widget.carList,
                            clinics: widget.clinicsList.length > 5
                                ? widget.clinicsList.sublist(5)
                                : widget.clinicsList,
                            pharmacies: widget.pharmaciesList.length > 5
                                ? widget.pharmaciesList.sublist(5)
                                : widget.pharmaciesList,
                            hServices: widget.hsList.length > 5
                                ? widget.hsList.sublist(5)
                                : widget.hsList)
                      ],
                    ));
              }
            }),
          ),
          StartWidgetTop(
            onSearch: (value) {
              if (selectedObjectType == null) {
                Navigator.of(context).pushNamed(SearchScr.route,
                    arguments: SearchArgu(
                        objectType: selectedObjectType, keyword: value)
                        .toArgu());
                return;
              }

              if (selectedObjectType == ObjectType.cars) {
                // Open Cars screen and prefill its search
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => CarsScr(initialKeyword: value)));
                return;
              }

              if (selectedObjectType == ObjectType.homeservices) {
                // Open HsCategoriesScr and prefill its search
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) =>
                        HsCategoriesScr(initialKeyword: value)));
                return;
              }

              Navigator.of(context).pushNamed(SearchScr.route,
                  arguments: SearchArgu(
                      objectType: selectedObjectType!, keyword: value)
                      .toArgu());
            },
            onCategoryChanged: (cat) {
              setState(() {
                selectedObjectType = cat;
              });
            },
            selectedCategory: selectedObjectType,
            categories: data,
          ),
        ],
      ),
    );
  }
}

class _CategoryNameMarquee extends StatelessWidget {
  final String text;

  const _CategoryNameMarquee({required this.text});

  @override
  Widget build(BuildContext context) {
    if (text.length < 12) {
      return Text(
        text,
        style: AppFontStyle(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ).getFontStyle(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return SizedBox(
      height: 18,
      child: Marquee(
        text: text,
        style: AppFontStyle(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ).getFontStyle(),
        blankSpace: 30,
        velocity: 25,
        pauseAfterRound: const Duration(seconds: 0),
        startPadding: 10,
      ),
    );
  }
}
