import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/filters/presentation/controller/filters_bloc.dart';
import 'package:super_app/features/property/presentation/controller/prop_bloc.dart';
import '../../../../core/services/services_locator.dart';
import '../../data/models/prop_detail_model/company.dart';
import '../widgets/bodies/company_body.dart';

class CompanyScr extends StatelessWidget {
  const CompanyScr({super.key});
  static const route = '/CompanyScr';

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    CompanyArgu arguments = CompanyArgu(company: Company());
    if (data != null) {
      arguments = CompanyArgu.fromArgu(data);
    }

    return BlocProvider(
        create: (context) => sl<FiltersBloc>(),
        child: BlocProvider(
          create: (context) => sl<PropBloc>(),
          child: BlocBuilder<PropBloc, PropState>(builder: (context, state) {
            return CompanyBody(
              company: arguments.company,
              isLoading: state.objectRequestState == RequestState.loading,
              propList: state.propList,
              agentList: state.agentList,
            );
          }),
        ));
  }
}

class CompanyArgu extends Equatable {
  final Company company;
  const CompanyArgu({required this.company});
  factory CompanyArgu.fromArgu(Map<String, dynamic> argu) =>
      CompanyArgu(company: argu['company']);

  Map<String, dynamic> toArgu() => {'company': company};

  @override
  List<Object?> get props => [company];
}
