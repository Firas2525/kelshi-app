import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../home/domain/usecases/save_item_uc.dart';
import '../../../../home/presentation/controller/home_bloc.dart';
import '../../../data/models/pharmacy_model.dart';

class PharmacyTop extends StatefulWidget {
  const PharmacyTop({super.key, required this.pharmacy, required this.fromSearch});
  final bool fromSearch;
  final PharmacyModel pharmacy;

  @override
  State<PharmacyTop> createState() => _PharmacyTopState();
}

class _PharmacyTopState extends State<PharmacyTop> {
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
            child: widget.pharmacy.images.isNotEmpty
                ? PageView.builder(
                    // controller: _pageController,
                    itemCount: widget.pharmacy.images.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return NetworkImageWithFallback(
                        imageUrl:
                        widget.pharmacy.images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,

                        defaultImg: ImgAsset.pharmacyDefaultImage,
                      );
                    },
                  )
                : const NetworkImageWithFallback(
              imageUrl:"",
              defaultImg: ImgAsset.pharmacyDefaultImage,   ),
          ),
        ),
        if (widget.pharmacy.images.isNotEmpty)
          Positioned(
            bottom: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "${_currentIndex+1} / ${widget.pharmacy.images.length}",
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
                                propertyID: widget.pharmacy.id!)));
                      },
                      child: CircleAvatar(
                        radius: 19,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: state.pharmSaveList
                              .map((e) => e.id ?? 0)
                              .toList()
                              .contains(widget.pharmacy.id)
                              ? Colors.orange
                              : Theme.of(context).scaffoldBackgroundColor,
                          child: widget.pharmacy.id == state.savePropID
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
