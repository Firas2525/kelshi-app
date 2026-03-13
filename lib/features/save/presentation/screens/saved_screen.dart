import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/utils/enums.dart';
import '../../../home/presentation/controller/home_bloc.dart';
import '../controller/save_bloc.dart';
import '../widgets/save_items_body.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  void initState() {
    if (context.read<SaveBloc>().state.propSaveList.isEmpty &&
        App.userModel.token != null) {
      context
          .read<SaveBloc>()
          .add(GetSavePropEvent(noParameters: NoParameters()));
    }
    if (
        App.userModel.token != null) {
      context
          .read<HomeBloc>()
          .add(GetSaveItemsEvent(noParameters: NoParameters()));
    }

    if (context.read<SaveBloc>().state.carSaveList.isEmpty &&
        App.userModel.token != null) {
      context
          .read<SaveBloc>()
          .add(GetSaveCarEvent(noParameters: NoParameters()));
    }


    if (context.read<SaveBloc>().state.hsSaveList.isEmpty &&
        App.userModel.token != null) {
      context
          .read<SaveBloc>()
          .add(GetSaveHsEvent(noParameters: NoParameters()));
      super.initState();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SaveBloc, SaveState>(
      builder: (context, state) {
        return SaveItemsBody(
            isLoading: state.savePropRequestState == RequestState.loading ||
                state.saveCarRequestState == RequestState.loading,
            salonsList: state.salonSaveList,
            carList: state.carSaveList,
            servicesList: state.hsSaveList,
            propList: state.propSaveList);
      },
    );
  }
}
