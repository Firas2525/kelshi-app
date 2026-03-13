import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/entertainment/presentation/controller/entain_bloc.dart';
import 'package:super_app/features/entertainment/presentation/widgets/entain_categories_widgets/entain_categories_body.dart';

import '../../../../core/services/services_locator.dart';

class EntainCategoriesScr extends StatelessWidget {
  const EntainCategoriesScr({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<EntainBloc>()
        ..add(GetEntainCategoriesEvent(noParameters: NoParameters())),
      child: BlocBuilder<EntainBloc, EntainState>(builder: (context, state) {
        return EntainCategoriesBody(
            categoriesLoading:
                state.categoriesRequestState == RequestState.loading,
            categories: state.servicesCategories);
      }),
    );
  }
}
