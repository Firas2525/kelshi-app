import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/filters/presentation/controller/filters_bloc.dart';
import 'package:super_app/features/filters/presentation/widgets/filters_body.dart';

// add filters
// get filters
// add function to get filters

class FiltersScreen extends StatelessWidget {
  const FiltersScreen(
      {super.key,
      this.onSave,
      this.onReset,
      this.onSaveAdd,
      this.hideSubcategoriesSalon = false,
      this.objectType = ObjectType.property});
  final Function(dynamic paramters)? onSave;
  final Function()? onSaveAdd;
  final Function()? onReset;
  final ObjectType objectType;
  final bool hideSubcategoriesSalon;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FiltersBloc, FiltersState>(builder: (context, state) {
      return FiltersBody(
        filtersModel: state.filtersModel,
        subCategories: state.subCategories,
        healthSubCategories: state.healthSubCategories,
        filtersPickedParameters: state.filtersPickedParameters,
        hideSubcategoriesSalon: hideSubcategoriesSalon,
        onReset: onReset,
        onSave: onSave,
        onSaveAdd: onSaveAdd,
        objectType: objectType,
        isLoading: state.filtersRequestState == RequestState.loading,
      );
    });
  }
}
