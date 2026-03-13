import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/salon/presentation/controller/salon_bloc.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/services/services_locator.dart';
import '../../../booked_appointments/presentation/screens/book_info_success_scr.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../data/models/salon_model/salon_model.dart';
import '../widgets/salon_body.dart';

class SalonDetailScr extends StatefulWidget {
  const SalonDetailScr({super.key});
  static const route = '/SalonDetailScr';

  @override
  State<SalonDetailScr> createState() => _SalonDetailScrState();
}

class _SalonDetailScrState extends State<SalonDetailScr> {
  SalonDetailArgu arguments = SalonDetailArgu(salon: SalonModel());

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      arguments = SalonDetailArgu.fromArgu(args);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => sl<SalonBloc>(),
        child: BlocConsumer<SalonBloc, SalonState>(
            listener: (context, state) {
              if (state.salonRequestState == RequestState.loaded) {
                Navigator.pushReplacementNamed(
                    context, BookInfoSuccessScr.route);
              }

            },
            listenWhen: (previous, current) =>
            previous.salonRequestState != current.salonRequestState,
            builder: (context, state) {

              if (state.salonByIdRequestState == RequestState.loaded) {
                arguments.salon = state.salon??arguments.salon ;
              }
              if (arguments.salon == null && state.salon==null) {
                context.read<SalonBloc>().add(GetSalonByIdEvent(
                    getBusinessByIdParameters: GetBusinessByIdParameters(
                        id: arguments.id.toString(), type: "salon")));
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                );
              }
              else {

                return SalonDetailBody(
                    salon: arguments.salon??state.salon!,
                    isLoading: state.salonRequestState == RequestState.loading,
                    isServicesLoading:
                    state.servicesRequestState == RequestState.loading,
                    services: state.services);
              }
            }));
  }
}

class SalonDetailArgu {
  SalonModel? salon;
  final int? id;

  SalonDetailArgu({this.salon, this.id});

  Map<String, dynamic> toArgu() => {'salon': salon, 'id': id};

  factory SalonDetailArgu.fromArgu(Map<String, dynamic> argu) {
    return SalonDetailArgu(salon: argu['salon'], id: argu['id']);
  }
}