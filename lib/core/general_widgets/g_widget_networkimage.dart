import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';

import '../../generated/l10n.dart';

class NetworkImageWithFallback extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final double? fontSize;
  final BoxFit fit;
  final String defaultImg;

  const NetworkImageWithFallback({
    super.key,
    required this.imageUrl,
    required this.defaultImg,
    this.fontSize,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    // If URL is null or empty → show text directly
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _noImageWidget(context,defaultImg);
    }

    // Use NetworkImage as the ImageProvider
    return Image(
      image: NetworkImage(imageUrl!),
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        // Called when NetworkImage fails to load (404, etc.)
        return _noImageWidget(context,defaultImg);
      },
    );
  }

  Widget _noImageWidget(BuildContext context,String defaultImg) {
    print("nooooo");
    return
      Container(width: MediaQuery.of(context).size.width,
        child: Image(
          image: AssetImage(defaultImg),
          width: width,
          height: height,
          fit: BoxFit.fill,
        ),
      )
      /*SizedBox(
      width: width,
      height: height,
      child: Center(
        child: Text(S.of(context).no_image,
            textAlign: TextAlign.center,
            style: AppFontStyle(fontSize: fontSize).getFontStyle()),
      ),
    )*/;
  }
}
