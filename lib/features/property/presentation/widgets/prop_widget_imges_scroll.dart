import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';

class PropWidgetImgesScroll {
  static Future<void> showPhotoGalleryDialog(
    BuildContext context, {
    required List<String> urls,
    int initialIndex = 0,
    String? title,
  }) async {
    assert(urls.isNotEmpty, 'urls cannot be empty');
    initialIndex = initialIndex.clamp(0, urls.length - 1);

    final pageController = PageController(initialPage: initialIndex);

    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'dismiss',
      barrierColor: Colors.black.withValues(alpha: 0.75),
      transitionBuilder: (ctx, anim, _, child) => FadeTransition(
        opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
        child: child,
      ),
      pageBuilder: (ctx, _, __) {
        final mq = MediaQuery.of(ctx);
        final double w = mq.size.width.clamp(320, 900);
        final double h =
            (mq.size.height * 0.80).clamp(280, mq.size.height - 72);

        int currentIndex = initialIndex;

        return Center(
          child: StatefulBuilder(
            builder: (context, setState) {
              return Material(
                type: MaterialType.transparency,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () =>
                      Navigator.of(context).pop(), // tap outside to close
                  child: SizedBox(
                    width: w,
                    height: h,
                    child: Stack(
                      children: [
                        // Gallery
                        IgnorePointer(
                          ignoring: false,
                          child: PhotoViewGallery.builder(
                            pageController: pageController,
                            itemCount: urls.length,
                            backgroundDecoration:
                                const BoxDecoration(color: Colors.transparent),
                            onPageChanged: (i) =>
                                setState(() => currentIndex = i),
                            builder: (context, index) {
                              final url = urls[index];
                              return PhotoViewGalleryPageOptions(
                                imageProvider: NetworkImage(url),
                                // Fit-to-screen on open
                                initialScale: PhotoViewComputedScale.contained,
                                minScale: PhotoViewComputedScale.contained,
                                maxScale: PhotoViewComputedScale.covered * 4.0,
                                tightMode: true,
                                heroAttributes: PhotoViewHeroAttributes(
                                    tag: 'net-$index-$url'),
                                errorBuilder: (_, __, ___) => const Center(
                                  child: Icon(Icons.broken_image,
                                      size: 48, color: Colors.white54),
                                ),
                              );
                            },
                            loadingBuilder: (_, event) {
                              final total = event?.expectedTotalBytes ?? 0;
                              final loaded = event?.cumulativeBytesLoaded ?? 0;
                              final progress =
                                  total > 0 ? loaded / total : null;
                              return Center(
                                  child: CircularProgressIndicator(
                                      value: progress));
                            },
                          ),
                        ),

                        // Chevrons (optional)
                        if (urls.length > 1) ...[
                          Align(
                            alignment: Alignment.centerLeft,
                            child: IconButton(
                              onPressed: () => pageController.previousPage(
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.easeOut,
                              ),
                              icon: CircleAvatar(
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.5),
                                child: const Icon(Icons.chevron_left,
                                    size: 35, color: Colors.black),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              onPressed: () => pageController.nextPage(
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.easeOut,
                              ),
                              icon: CircleAvatar(
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.5),
                                child: const Icon(Icons.chevron_right,
                                    size: 35, color: Colors.black),
                              ),
                            ),
                          ),
                        ],

                        // 🔻 Thumbnail strip (replaces dots)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            height: 78, // strip height
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: urls.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 8),
                              itemBuilder: (context, i) {
                                final active = i == currentIndex;
                                return GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    pageController.animateToPage(
                                      i,
                                      duration:
                                          const Duration(milliseconds: 220),
                                      curve: Curves.easeOut,
                                    );
                                  },
                                  child: Container(
                                    width: 100, // thumb width
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: active
                                            ? Colors.white
                                            : Colors.white38,
                                        width: active ? 3 : 1,
                                      ),
                                      boxShadow: [
                                        if (active)
                                          BoxShadow(
                                            color: Colors.black
                                                .withValues(alpha: 0.25),
                                            blurRadius: 6,
                                            offset: const Offset(0, 2),
                                          )
                                      ],
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: NetworkImageWithFallback(
                                        imageUrl:
                                        urls[i],
                                        fit: BoxFit.cover,

                                        defaultImg: ImgAsset.propertiesDefaultImage,
                                        // Optional: request smaller images for thumbs to save bandwidth
                                        // (only some servers honor these query hints)
                                        // cacheWidth: 300,
                                       /* loadingBuilder: (c, child, ev) =>
                                            ev == null
                                                ? child
                                                : const Center(
                                                    child: SizedBox(
                                                      width: 18,
                                                      height: 18,
                                                      child:
                                                          CircularProgressIndicator(
                                                              strokeWidth: 2),
                                                    ),
                                                  ),
                                        errorBuilder: (_, __, ___) => Container(
                                          color: Colors.white10,
                                          alignment: Alignment.center,
                                          child: const Icon(
                                              Icons.image_not_supported,
                                              color: Colors.white54),
                                        ),*/
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );

    pageController.dispose();
  }
}
