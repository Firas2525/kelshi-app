import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/save/presentation/controller/save_bloc.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../save/domain/usecases/save_prop_uc.dart';
import '../../../../products/presentation/widgets/object_detail_widgets/obj_d_widget_video.dart';

class PropCardWidgetImages extends StatefulWidget {
  const PropCardWidgetImages({super.key, required this.propModel});
  final PropModel propModel;

  @override
  State<PropCardWidgetImages> createState() => _PropCardWidgetImagesState();
}

class _PropCardWidgetImagesState extends State<PropCardWidgetImages> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  final List<_Media> mediaList = [];

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    mediaList.clear();
    mediaList.addAll(
        widget.propModel.images?.map((e) => _Media(imgUrl: e)).toList() ?? []);
    mediaList.addAll(
        widget.propModel.videos?.map((e) => _Media(videoUrl: e)).toList() ??
            []);

    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: SizedBox(
            height: 200,
            width: double.infinity,
            child: mediaList.isNotEmpty
                ? PageView.builder(
                    controller: _pageController,
                    itemCount: mediaList.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return mediaList[index].videoUrl != null
                          ? ObjDWidgetVideo(url: mediaList[index].videoUrl!)
                          : NetworkImageWithFallback(
                        imageUrl:
                              mediaList[index].imgUrl!,
                              fit: BoxFit.cover,
                              width: double.infinity,

                        defaultImg: ImgAsset.propertiesDefaultImage,
                            );
                    },
                  )
                : NetworkImageWithFallback(
              imageUrl:"",
              defaultImg: ImgAsset.propertiesDefaultImage,),
          ),
        ),

        // Image count card
        if (mediaList.isNotEmpty)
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
                "${_currentIndex + 1} / ${mediaList.length}",
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),

        if (App.userModel.token != null)
          Positioned(
              top: 8,
              right: 8,
              child: BlocBuilder<SaveBloc, SaveState>(
                buildWhen: (previous, current) =>
                    previous.savePropRequestState !=
                    current.savePropRequestState,
                builder: (context, state) {
                  return Padding(
                    padding: EdgeInsets.all(10),
                    child: InkWell(
                      onTap: () {
                        context.read<SaveBloc>().add(SavePropEvent(
                            savePropParameters: SavePropParameters(
                                propID: widget.propModel.id!)));
                      },
                      child: CircleAvatar(
                        radius: 19,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: state.propSaveList
                                  .map((e) => e.id ?? 0)
                                  .toList()
                                  .contains(widget.propModel.id)
                              ? Colors.orange
                              : Theme.of(context).scaffoldBackgroundColor,
                          child: widget.propModel.id == state.savePropID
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

class _Media {
  final String? videoUrl;
  final String? imgUrl;

  _Media({this.videoUrl, this.imgUrl});
}
