import 'package:flutter/material.dart';

import '../../../../../configs/app_locale.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';

class ImagesSlider extends StatefulWidget {
  const ImagesSlider(
      {super.key,
      required this.images,
      this.isPharmacy = false,
      this.isCompany = false});

  final List<String> images;
  final bool isPharmacy;
  final bool isCompany;

  @override
  ImagesSliderState createState() => ImagesSliderState();
}

class ImagesSliderState extends State<ImagesSlider> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final List<String> images = widget.images;
    final localeController = LocaleControllerProvider.of(context);
    final langCode = localeController.locale.languageCode;
    return Stack(
      children: [
        // الصور مع السحب
        images.isEmpty
            ? NetworkImageWithFallback(
                imageUrl: "",
                defaultImg: widget.isPharmacy
                    ? ImgAsset.pharmacyDefaultImage
                    : widget.isCompany
                        ? ImgAsset.transportBackground
                        : ImgAsset.healthcareDefaultImage,
              )
            : PageView.builder(
                controller: _pageController,
                itemCount: images.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return NetworkImageWithFallback(
                    imageUrl: images[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    defaultImg: ImgAsset.healthcareDefaultImage,
                  );
                },
              ),
        Positioned(
          top: 40,
          left: langCode == 'en' ? 16 : null,
          right: langCode == 'ar' ? 16 : null,
          child: GestureDetector(
            child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: Icon(Icons.arrow_back, color: Colors.white, size: 28)),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ),

        Positioned(
          bottom: 20,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              images.length,
              (index) => AnimatedContainer(
                duration: Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 12 : 8,
                height: _currentPage == index ? 12 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index ? Colors.white : Colors.white54,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
