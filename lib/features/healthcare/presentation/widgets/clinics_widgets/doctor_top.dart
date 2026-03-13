import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../home/domain/usecases/save_item_uc.dart';
import '../../../../home/presentation/controller/home_bloc.dart';

class DoctorTop extends StatefulWidget {
  const DoctorTop({super.key, required this.fromSearch, required this.doctor});
   final bool fromSearch;
    final DoctorModel doctor;
  @override
  State<DoctorTop> createState() => _DoctorTopState();
}

class _DoctorTopState extends State<DoctorTop> {


  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
          child: SizedBox(
            height: widget.fromSearch?246: 132,
            width: double.infinity,
            child:
            NetworkImageWithFallback(
              imageUrl:widget.doctor.image.toString(),
              defaultImg: ImgAsset.healthcareDefaultImage,
            )
            ,
          ),
        ),
      ],
    );
  }
}
