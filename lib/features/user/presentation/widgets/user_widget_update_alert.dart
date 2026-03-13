import 'dart:io';

import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app.dart';
import '../../../../generated/l10n.dart';

class UserWidgetUpdateAlert {
  void showPersistentUpdate(bool force) {
    final androidId = 'com.kelshi.kelshiapp';
    final iosId = '6752945139';
    final Uri storeUrl = Platform.isIOS
        ? Uri.parse('https://apps.apple.com/app/id$iosId')
        : Uri.parse('https://play.google.com/store/apps/details?id=$androidId');

    UpdateOverlay.show(
      barrierDismissible: !force,
      dismissOnBack: !force,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          width: MediaQuery.of(App.scaffoldMessengerKey.currentContext!)
                  .size
                  .width *
              2 /
              3,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  S
                      .of(App.scaffoldMessengerKey.currentContext!)
                      .update_required,
                  style: AppFontStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)
                      .getFontStyle()),
              const SizedBox(height: 12),
              Text(S.of(App.scaffoldMessengerKey.currentContext!).update_text,
                  style: AppFontStyle(color: Colors.grey[500]).getFontStyle()),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!force)
                    TextButton(
                      onPressed: UpdateOverlay.hide,
                      child: Text(
                          S.of(App.scaffoldMessengerKey.currentContext!).Later,
                          style: AppFontStyle(color: Colors.black87)
                              .getFontStyle()),
                    ),
                  TextButton(
                    onPressed: () async {
                      if (await canLaunchUrl(storeUrl)) {
                        await launchUrl(storeUrl,
                            mode: LaunchMode.externalApplication);
                      }
                    },
                    child: Text(
                        S.of(App.scaffoldMessengerKey.currentContext!).update,
                        style: AppFontStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold)
                            .getFontStyle()),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UpdateOverlay {
  static OverlayEntry? _entry;

  static bool get isShowing => _entry != null;

  static void show({
    required Widget child,
    bool barrierDismissible = false,
    bool dismissOnBack = false,
  }) {
    if (_entry != null) return;

    _entry = OverlayEntry(
      builder: (_) => WillPopScope(
        onWillPop: () async => dismissOnBack,
        child: Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                ignoring: !barrierDismissible,
                child: const ModalBarrier(), // blocks taps
              ),
            ),
            Center(
              child: Material(
                color: Colors.white,
                elevation: 12,
                borderRadius: BorderRadius.circular(16),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );

    App.scaffoldMessengerKey.currentState!.overlay!.insert(_entry!);
  }

  static void hide() {
    _entry?.remove();
    _entry = null;
  }
}
