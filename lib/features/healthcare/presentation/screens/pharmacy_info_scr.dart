import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../core/general_widgets/g_widget_map.dart';
import '../../../../core/general_widgets/g_widget_search_txt_field.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../../start/presentation/widgets/property_start_card.dart';
import '../../data/models/pharmacy_model.dart';
import '../../domain/usecases/get_products.dart';
import '../controller/healthcare_bloc.dart';
import '../widgets/images_slider.dart';
import '../widgets/pharmacies_widgets/pharmacy_details_widget.dart';
import '../widgets/pharmacies_widgets/products_listview.dart';

Color borderPharColor = Color(0xff97979780);
Color cardColor = Color(0xff181A20);

class PharmacyInfoScr extends StatefulWidget {
  const PharmacyInfoScr({super.key, this.pharmacy, required this.id});

  final PharmacyModel? pharmacy;
  final int id;

  @override
  State<PharmacyInfoScr> createState() => _PharmacyInfoScrState();
}

class _PharmacyInfoScrState extends State<PharmacyInfoScr> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    context.read<HealthcareBloc>().state.pharmacy = null;
    if (widget.pharmacy != null ) {
      context.read<HealthcareBloc>().add(GetProductsEvent(
          getProductsParameters: GetProductsParameters(
              businessId: widget.pharmacy == null
                  ? context.read<HealthcareBloc>().state.pharmacy!.id
                  : widget.pharmacy!.id)));
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(body:
        BlocBuilder<HealthcareBloc, HealthcareState>(builder: (context, state) {
      if (widget.pharmacy != null) {
        if (state.productsState == RequestState.loaded) {
          return Stack(
            children: [
              ListView(
                children: [
                  PharmacyDetailsWidget(
                    pharmacy: widget.pharmacy!,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: GWidgetSearchTxtField(
                      openDrawer: () {},
                      showFilters: false,
                      controller: searchController,
                      onSubmitted: (key) {
                        context.read<HealthcareBloc>().add(GetProductsEvent(
                            getProductsParameters: GetProductsParameters(
                                businessId: widget.pharmacy != null
                                    ? widget.pharmacy!.id
                                    : state.pharmacy!.id,
                                key: key)));
                      },
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).products,
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: isLight ? Colors.black : Colors.white),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              /*Text(
                              S.of(context).SeeAll,
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.primary),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              Icons.arrow_forward,
                              size: 13,
                              color: AppColors.primary,
                            )*/
                            ],
                          ),
                        ],
                      )),
                  SizedBox(
                    height: 20,
                  ),
                  state.productsState==RequestState.loading?
                      SizedBox(height: 180,):

                  ProductsListView(products: state.productList),
                  SizedBox(
                    height: 95,
                  ),
                ],
              ),
              Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 20),
                      child: PropStartCardWidgetButtons(
                        phone: state.pharmacy?.phone??"",
                        id: state.pharmacy!.id,
                        /*onBook: () {
                        if (App.userModel.token==null) {
                          Navigator.pushNamed(context, LoginScr.route);
                        }
                        else if (typeOfServiceIndex == -1) {
                          App.snackBar(
                              body: "please select booking type",
                              isSucess: false);
                        }  else if (selectedDate == "") {
                          App.snackBar(
                              body: "please select booking date",
                              isSucess: false);
                        } else {

                          context.read<HealthcareBloc>().add(BookClinicEvent(
                              bookClinicParameters: BookClinicParameters(
                                  context,
                                  date: selectedDate,
                                  doctorId: state.doctorClinicList[0].id,
                                  type:
                                  typeOfServiceIndex==1?
                                  "home_visit"
                                      :
                                  state.doctorClinicList[0].callBooking!=false?
                                  "call_booking": "home_visit", phone:App.userModel.user?.phone ?? '',
                                  email: App.userModel.user?.email ?? '')));
                        }
                      },*/ isProp: false,
                      )))
            ],
          );
        }
        else if (state.productsState == RequestState.loading) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        } else {
          return  Center(
              child: CircularProgressIndicator(
              color: AppColors.primary,
          ));
        }
      } else {
        if (state.pharmacy == null) {
          context.read<HealthcareBloc>().add(GetPharmacyByIdEvent(
              getBusinessByIdParameters: GetBusinessByIdParameters(
                  id: widget.id.toString(), type: "pharmacy")));
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          );
        } else if (state.getPharmacyByIdState == RequestState.loaded) {
          return Stack(
            children: [
              ListView(
                children: [
                  PharmacyDetailsWidget(
                    pharmacy: state.pharmacy!,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: GWidgetSearchTxtField(
                      openDrawer: () {},
                      showFilters: false,
                      controller: searchController,
                      onSubmitted: (key) {
                        context.read<HealthcareBloc>().add(GetProductsEvent(
                            getProductsParameters: GetProductsParameters(
                                businessId: state.pharmacy != null
                                    ? state.pharmacy!.id
                                    : state.pharmacy!.id,
                                key: key)));
                      },
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).products,
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: isLight ? Colors.black : Colors.white),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              /*Text(
                              S.of(context).SeeAll,
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.primary),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              Icons.arrow_forward,
                              size: 13,
                              color: AppColors.primary,
                            )*/
                            ],
                          ),
                        ],
                      )),
                  SizedBox(
                    height: 20,
                  ),
                  if(state.productsState !=RequestState.loading)
                  ProductsListView(products: state.productList),
                  SizedBox(
                    height: 95,
                  ),
                ],
              ),
              if (state.pharmacy?.phone != null)
          Align(
          alignment: Alignment.bottomCenter,
          child:SafeArea(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      color: Colors.white12,
                      child: GWidgetCallButtons(
                        phone: state.pharmacy!.phone,
                        height: 45,
                        id: -1,
                        isProp: false,
                        saveLeads: false,

                      ),
                    )))
              /*
          Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
          padding:
          EdgeInsets.symmetric(horizontal: 20),
          child: PropStartCardWidgetButtons(
          phone: state.pharmacy?.phone??"",
          id: state.pharmacy!.id,
          /*onBook: () {
                        if (App.userModel.token==null) {
                          Navigator.pushNamed(context, LoginScr.route);
                        }
                        else if (typeOfServiceIndex == -1) {
                          App.snackBar(
                              body: "please select booking type",
                              isSucess: false);
                        }  else if (selectedDate == "") {
                          App.snackBar(
                              body: "please select booking date",
                              isSucess: false);
                        } else {

                          context.read<HealthcareBloc>().add(BookClinicEvent(
                              bookClinicParameters: BookClinicParameters(
                                  context,
                                  date: selectedDate,
                                  doctorId: state.doctorClinicList[0].id,
                                  type:
                                  typeOfServiceIndex==1?
                                  "home_visit"
                                      :
                                  state.doctorClinicList[0].callBooking!=false?
                                  "call_booking": "home_visit", phone:App.userModel.user?.phone ?? '',
                                  email: App.userModel.user?.email ?? '')));
                        }
                      },*/ isProp: false,
          )))*/
            ],
          );
        }
        return Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ));
      }
    }));
  }
}
