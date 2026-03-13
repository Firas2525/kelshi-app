import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/salon/presentation/controller/salon_bloc.dart';

import '../../../../core/services/services_locator.dart';
import '../../../home/domain/usecases/get_salons_uc.dart';
import '../widgets/salon_categ_body.dart';

class SalonCategScr extends StatelessWidget {
  const SalonCategScr({super.key, required this.onCategoryPicked});
  final Function(GetSalonsParameters parameters, {String? title})
      onCategoryPicked;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SalonBloc>(),
      child: BlocBuilder<SalonBloc, SalonState>(
        builder: (context, state) {
          return SalonCategBody(
            loading: state.servicesRequestState == RequestState.loading,
            subCategories: state.subcategories,
            onCategoryPicked: onCategoryPicked,
          );
        },
      ),
    );
  }
}
