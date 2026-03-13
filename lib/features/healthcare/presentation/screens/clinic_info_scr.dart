import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors_and_nurses.dart';
import 'package:super_app/features/healthcare/presentation/controller/healthcare_bloc.dart';
import 'package:super_app/features/healthcare/presentation/screens/doctor_info_scr.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../core/general_widgets/g_widget_map.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../../start/presentation/widgets/property_start_card.dart';
import '../../../start/presentation/widgets/salon_start_widget_card.dart';
import '../../../user/presentation/screens/login_scr.dart';
import '../../domain/usecases/book_clinic.dart';
import '../widgets/clinics_widgets/book_clinic_widget.dart';
import '../widgets/clinics_widgets/clinic_info_widget.dart';
import '../widgets/clinics_widgets/column_clinic_rate_widget.dart';
import '../widgets/images_slider.dart';
import 'hospital_info_scr.dart';

Color borderPharColor = Color(0xff979797);
Color cardColor = Color(0xff181A20);

class ClinicInfoScr extends StatefulWidget {
  const ClinicInfoScr({super.key, required this.clinic,required this.id});
  final int id;
  final ClinicModel? clinic;

  @override
  State<ClinicInfoScr> createState() => _ClinicInfoScrState();
}

class _ClinicInfoScrState extends State<ClinicInfoScr> {
  TextEditingController searchController = TextEditingController();
  String selectedDate = "";
  int typeOfServiceIndex = -1;
  @override
  void initState() {
    context.read<HealthcareBloc>().state.clinic=null;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(body:
        BlocBuilder<HealthcareBloc, HealthcareState>(builder: (context, state) {
          if(state.clinic!=null){
      if (state.doctorState == RequestState.loaded) {
        return Stack(
          children: [
            ListView(
              children: [
                SizedBox(
                    height: 250, child: ImagesSlider(images: state.clinic!.images)),
                SizedBox(
                  height: 20,
                ),
                ClinicInfoWidget(
                  clinic: state.clinic,
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      color: borderPharColor.withOpacity(0.5),
                    )),
                SizedBox(height: 10),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    S.of(context).LocationOnTheMap,
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: isLight ? Colors.black : Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GWidgetMap(
                      latitude: double.parse(state.clinic!.lat),
                      longitude: double.parse(state.clinic!.lng),
                    )),
                SizedBox(
                  height: 10,
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      color: borderPharColor.withOpacity(0.5),
                    )),
                SizedBox(height: 10),
               /* state.doctorClinicList.length == 1 && state.nursesClinicList.isEmpty
                    ? BookClinicWidget(
                        doctorList: state.doctorClinicList,
                  selectedDate: selectedDate,
                  typeOfServiceIndex: typeOfServiceIndex,
                  onChangeType: (index) {

                    print(index);
                    setState(() {
                      typeOfServiceIndex = index;
                    });
                  },
                  onChangeDate: (index) {

                    setState(() {
                      final item = state.doctorClinicList[0].bookingDate[index];
                      String dayName = item.dayName.toString().toLowerCase();
                      item.isClosed
                          ? null
                          :
                      selectedDate =
                          state.doctorClinicList[0].bookingDate[index].date;
                    });
                  },
                      )
                    : Container(),*/
                SizedBox(height: 10),
                for (int i = 0; i < state.doctorClinicList.length; i++)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      i == 0
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              child: Text(
                                S.of(context).ClinicDoctors,
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: isLight ? Colors.black : Colors.white),
                              ))
                          : Container(),
                      GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  DoctorInfoScr(doctor: state.doctorClinicList[i]),
                            ));
                          },
                          child: DoctorWidget(doctor: state.doctorClinicList[i])),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                for (int i = 0; i < state.nursesClinicList.length; i++)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      i == 0
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              child: Text(
                                S.of(context).ClinicNurses,
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: isLight ? Colors.black : Colors.white),
                              ))
                          : Container(),
                      GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  DoctorInfoScr(doctor: state.nursesClinicList[i]),
                            ));
                          },
                          child: DoctorWidget(doctor: state.nursesClinicList[i])),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                const SizedBox(height: 5),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isLight
                          ? Colors.grey.withValues(alpha: 0.1)
                          : Colors.white12,
                      border: Border.all(
                          color: isLight
                              ? Colors.grey.withValues(alpha: 0.5)
                              : Colors.white24)),
                  child: ColumnClinicRateWidget(
                    clinic: state.clinic,
                    //doctor:doctor
                  ),
                ),
                SizedBox(height: 95),
              ],
            ),
            if (state.clinic?.phone != null)
              Align(
                  alignment: Alignment.bottomCenter,
                  child:SafeArea(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        color: Colors.white12,
                        child: GWidgetCallButtons(
                          phone: state.clinic!.phone,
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
                      phone: state.clinic?.phone??"",
                      id: state.clinic!.id,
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
      else if (state.doctorState == RequestState.loading) {
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        );
      } else {
        return SizedBox();
      }}
          else{
            if(state.clinic==null){

              context.read<HealthcareBloc>().add(GetClinicByIdEvent(
                  getBusinessByIdParameters: GetBusinessByIdParameters(
                      id: widget.id.toString(), type: "clinic")));
              return Center(child: CircularProgressIndicator(color: AppColors.primary,),);
            }
            else if(state.getClinicByIdState == RequestState.loaded){
                return   Stack(
                  children: [
                    ListView(
                      children: [
                        SizedBox(
                            height: 250, child: ImagesSlider(images: state.clinic!.images)),
                        SizedBox(
                          height: 20,
                        ),
                        ClinicInfoWidget(
                          clinic: state.clinic,
                        ),


                        /*state.doctorClinicList.length == 1 && state.nursesClinicList.isEmpty
                            ?BookClinicWidget(
                          doctorList: state.doctorClinicList,
                          selectedDate: selectedDate,
                          typeOfServiceIndex: typeOfServiceIndex,
                          onChangeType: (index) {
                            print(index);
                            setState(() {
                              typeOfServiceIndex = index;
                            });
                          },
                          onChangeDate: (index) {
                            print(index);
                            setState(() {
                              final item = state.doctorClinicList[0].bookingDate[index];
                              String dayName = item.dayName.toString().toLowerCase();
                              item.isClosed
                                  ? null
                                  :
                              selectedDate =
                                  state.doctorClinicList[0].bookingDate[index].date;
                            });
                          },
                        )
                            : Container(),*/
                        SizedBox(height: 10),
                        for (int i = 0; i < state.doctorClinicList.length; i++)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              i == 0
                                  ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  child: Text(
                                    S.of(context).ClinicDoctors,
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: isLight ? Colors.black : Colors.white),
                                  ))
                                  : Container(),
                              GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) =>
                                          DoctorInfoScr(doctor: state.doctorClinicList[i]),
                                    ));
                                  },
                                  child: DoctorWidget(doctor: state.doctorClinicList[i])),
                              SizedBox(
                                height: 10,
                              ),
                            ],
                          ),
                        for (int i = 0; i < state.nursesClinicList.length; i++)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              i == 0
                                  ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  child: Text(
                                    S.of(context).ClinicNurses,
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: isLight ? Colors.black : Colors.white),
                                  ))
                                  : Container(),
                              GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) =>
                                          DoctorInfoScr(doctor: state.nursesClinicList[i]),
                                    ));
                                  },
                                  child: DoctorWidget(doctor: state.nursesClinicList[i])),
                              SizedBox(
                                height: 10,
                              ),
                            ],
                          ),
                        const SizedBox(height: 10),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: isLight
                                  ? Colors.grey.withValues(alpha: 0.1)
                                  : Colors.white12,
                              border: Border.all(
                                  color: isLight
                                      ? Colors.grey.withValues(alpha: 0.5)
                                      : Colors.white24)),
                          child: ColumnClinicRateWidget(
                            clinic: state.clinic,
                            //doctor:doctor
                          ),
                        ),
                        SizedBox(height: 60),
                      ],
                    ),
                    if (state.clinic?.phone != null)
                      Align(
                          alignment: Alignment.bottomCenter,
                          child:SafeArea(
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                color: Colors.white12,
                                child: GWidgetCallButtons(
                                  phone: state.clinic!.phone,
                                  height: 45,
                                  id: -1,
                                  isProp: false,
                                  saveLeads: false,

                                ),
                              )))/*
                    Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                            padding:

                            EdgeInsets.symmetric(horizontal: 20),
                            child: PropStartCardWidgetButtons(
                              phone: state.clinic?.phone??"",
                              id: state.clinic!.id,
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
            return SizedBox();
          }
    }));
  }
}

