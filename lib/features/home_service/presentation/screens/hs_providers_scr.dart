import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';
import 'package:super_app/features/home_service/domain/usecases/get_services_uc.dart';
import 'package:super_app/features/home_service/presentation/controller/home_serv_bloc.dart';
import 'package:super_app/features/home_service/presentation/widgets/hs_providers_widgets/hs_providers_body.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/enums.dart';

class HsProvidersScr extends StatelessWidget {
  const HsProvidersScr({super.key});
  static const route = '/HsProvidersScr';

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    HsProvidersArgu hsProvidersArgu =
        HsProvidersArgu(serviceCategoryModel: ServiceCategoryModel());
    if (data != null) {
      hsProvidersArgu = HsProvidersArgu.fromArgu(data);
    }

    return BlocProvider(
      create: (context) => sl<HomeServBloc>()
        ..add(GetHomeServicesEvent(
            getHomeServicesParameters: GetHomeServicesParameters(
                page: 1, typeID: hsProvidersArgu.serviceCategoryModel.id))),
      child:
          BlocBuilder<HomeServBloc, HomeServState>(builder: (context, state) {
        return HsProvidersBody(
            serviceCategoryModel: hsProvidersArgu.serviceCategoryModel,
            loading: state.servicesRequestState == RequestState.loading,
            servicesEnd: state.servicesEnd,
            services: state.services);
      }),
    );
  }
}

class HsProvidersArgu {
  final ServiceCategoryModel serviceCategoryModel;

  HsProvidersArgu({required this.serviceCategoryModel});

  Map<String, dynamic> toArgu() =>
      {'serviceCategoryModel': serviceCategoryModel};

  factory HsProvidersArgu.fromArgu(Map<String, dynamic> argu) {
    return HsProvidersArgu(serviceCategoryModel: argu['serviceCategoryModel']);
  }
}
