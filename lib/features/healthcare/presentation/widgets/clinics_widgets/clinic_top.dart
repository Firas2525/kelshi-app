import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../home/domain/usecases/save_item_uc.dart';
import '../../../../home/presentation/controller/home_bloc.dart';

class ClinicTop extends StatefulWidget {
  const ClinicTop({super.key, required this.fromSearch, required this.clinic});
   final bool fromSearch;
    final ClinicModel clinic;
  @override
  State<ClinicTop> createState() => _ClinicTopState();
}

class _ClinicTopState extends State<ClinicTop> {
  int _currentIndex = 0;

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
            child: widget.clinic.images.isNotEmpty
                ? PageView.builder(
                    // controller: _pageController,
                    itemCount: widget.clinic.images.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return NetworkImageWithFallback(
                        imageUrl:
                        widget.clinic.images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,

                        defaultImg: ImgAsset.healthcareDefaultImage,
                      );
                    },
                  )
                : const NetworkImageWithFallback(
              defaultImg: ImgAsset.healthcareDefaultImage,
              imageUrl:"",),
          ),
        ),
        if (widget.clinic.images.isNotEmpty)
          Positioned(
            bottom: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(  "${_currentIndex+1} / ${widget.clinic.images.length}",
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),

        if (App.userModel.token != null)
          Positioned(
              top: 8,
              right: 8,
              child: BlocBuilder<HomeBloc, HomeState>(
                buildWhen: (previous, current) =>
                previous.savePropRequestState !=
                    current.savePropRequestState,
                builder: (context, state) {
                  return Padding(
                    padding: EdgeInsets.all(10),
                    child: InkWell(
                      onTap: () {
                        context.read<HomeBloc>().add(SaveItemEvent(
                            saveItemParameters: SaveItemParameters(
                                isCategory: false,
                                propertyID: widget.clinic.id!)));
                      },
                      child: CircleAvatar(
                        radius: 19,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: state.clinicSaveList
                              .map((e) => e.id ?? 0)
                              .toList()
                              .contains(widget.clinic.id)
                              ? Colors.orange
                              : Theme.of(context).scaffoldBackgroundColor,
                          child: widget.clinic.id == state.savePropID
                              ? SizedBox(
                              width: 20,
                              height: 20,
                              child: GWidgetLoadingCircle(
                                color:
                                isLight ? Colors.black : Colors.white,
                              ))
                              : Icon(
                            Icons.bookmark_add_outlined,
                            color: isLight ? Colors.black : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              )),
      ],
    );
  }
}
