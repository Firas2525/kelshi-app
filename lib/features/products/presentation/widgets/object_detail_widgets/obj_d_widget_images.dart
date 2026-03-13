import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:super_app/core/utils/assets_manager.dart';

import '../../../../../app.dart';
import '../../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../../core/utils/enums.dart';
import '../../../../property/presentation/widgets/prop_widget_imges_scroll.dart';
import 'obj_d_widget_video.dart';

class ObjDWidgetImages extends StatefulWidget {
  const ObjDWidgetImages(
      {super.key,
      required this.images,
      required this.objectType,
      this.videos = const [],
      this.saveWidget});
  final List<String> images;
  final List<String> videos;
  final ObjectType objectType;
  final Widget? saveWidget;

  @override
  State<ObjDWidgetImages> createState() => _ObjDWidgetImagesState();
}

class _ObjDWidgetImagesState extends State<ObjDWidgetImages> {
  int _currentIndex = 0;
  final PageController _controller = PageController();
  final List<_Media> mediaList = [];

  @override
  Widget build(BuildContext context) {
    mediaList.clear();
    mediaList.addAll(widget.images.map((e) => _Media(imgUrl: e)).toList());
    mediaList.addAll(widget.videos.map((e) => _Media(videoUrl: e)).toList());
    return Stack(
      children: [
        mediaList.isEmpty
            ? SizedBox(
                height: 220,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: 1,
                  itemBuilder: (context, index) => Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        widget.objectType == ObjectType.property
                            ? ImgAsset.apiPropProduct
                            : ImgAsset.apiSalonsProduct,
                        fit: BoxFit.cover,
                      ),
                      Container(color: Colors.black.withValues(alpha: 0.2)),
                    ],
                  ),
                ),
              )
            : InkWell(
                onTap: () async {},
                child: SizedBox(
                  height: 220,
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: mediaList.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) =>
                        mediaList[index].videoUrl != null
                            ? ObjDWidgetVideo(url: mediaList[index].videoUrl!)
                            : InkWell(
                                onTap: () async {
                                  await PropWidgetImgesScroll
                                      .showPhotoGalleryDialog(context,
                                          initialIndex: _currentIndex,
                                          urls: widget.images);
                                },
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    NetworkImageWithFallback(
                                      imageUrl:
                                      mediaList[index].imgUrl!,
                                      fit: BoxFit.cover,

                                      defaultImg:
                                      widget.objectType==ObjectType.salon?
                                      ImgAsset.salonDefaultImage:
                                      widget.objectType==ObjectType.property?
                                      ImgAsset.propertiesDefaultImage:
                                      widget.objectType==ObjectType.healthcare?
                                      ImgAsset.healthcareDefaultImage:
                                      widget.objectType==ObjectType.homeservices?
                                      ImgAsset.serviceDefaultImage:
                                      widget.objectType==ObjectType.cars?
                                      ImgAsset.carDefaultImage:
                                      ImgAsset.healthcareDefaultImage,
                                    ),
                                    Container(
                                        color: Colors.black
                                            .withValues(alpha: 0.2)),
                                  ],
                                ),
                              ),
                  ),
                ),
              ),
        Padding(
          padding: EdgeInsets.all(20),
          child: InkWell(
            onTap: () => Navigator.pop(context),
            child: CircleAvatar(
              backgroundColor: Colors.white38,
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
        ),
        if (App.userModel.token != null)
          Align(
              alignment: Intl.getCurrentLocale() == 'en'
                  ? Alignment.topRight
                  : Alignment.topLeft,
              child: widget.saveWidget),
        Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
              height: 200,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                      mediaList.length,
                      (index) => Padding(
                            padding: EdgeInsets.only(right: 3.5),
                            child: CircleAvatar(
                              backgroundColor: index == _currentIndex
                                  ? Colors.white
                                  : Colors.white54,
                              radius: 4.5,
                            ),
                          )))),
        )
      ],
    );
  }
}

class _Media {
  final String? videoUrl;
  final String? imgUrl;
  _Media({this.videoUrl, this.imgUrl});
}
