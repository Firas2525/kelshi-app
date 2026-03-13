
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/utils/assets_manager.dart';
import 'package:super_app/features/booked_appointments/presentation/controller/appoint_bloc.dart';
import '../../../../app.dart';
import '../../../../configs/app_locale.dart';
import '../../../../core/general_functions/g_fun_phone.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/appoint_model/appoint_model.dart';
import '../../domain/usecases/decline_appoint_uc.dart';
import 'ba_widget_cancel_alert.dart';

class BaWidgetCard extends StatelessWidget {
  const BaWidgetCard(
      {super.key,
      required this.onPress,
      required this.appointModel,
      this.deleteLoading = false});

  final Function() onPress;
  final AppointModel appointModel;
  final bool deleteLoading;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;

    return InkWell(
      // onTap: onPress,
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
            color: isLight ? Colors.white : null,
            border: Border.all(color: Colors.white24),
            borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 29,
                  backgroundColor: isLight ? Colors.black26 : Colors.white,
                  child: CircleAvatar(
                    radius: 28.5,
                    backgroundImage: appointModel.service == null
                        ? NetworkImage(appointModel.doctor?.image ?? "")
                        : appointModel.service?.business?.logo == null
                            ? null
                            : NetworkImage(
                                appointModel.service!.business!.logo!),
                    backgroundColor: isLight
                        ? Colors.white
                        : Theme.of(context).scaffoldBackgroundColor,
                    child: appointModel.service == null
                        ? Image.asset(
                            ImgAsset.clinicsIcon,
                            width: 25,
                            color: isLight ? AppColors.primary : null,
                            fit: BoxFit.contain,
                          )
                        : Image.asset(
                            ImgAsset.salonsIcon,
                            width: 25,
                            color: isLight ? AppColors.primary : null,
                            fit: BoxFit.contain,
                          ),
                    onBackgroundImageError: (e, error) {},
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          appointModel.service == null
                              ? '${appointModel.doctor?.name}'
                              : appointModel.service?.business?.name ?? "",
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: AppFontStyle(fontSize: 15).getFontStyle()),
                      SizedBox(height: 5),

                      Text(
                          appointModel.service == null
                              ? '${appointModel.doctor?.description.toString()
                              .replaceAll('&nbsp', '')
                              .replaceAll(';', '')}'.replaceAll('</p>', '').replaceAll('<p>', '')
                              : appointModel.service?.business?.description.toString()
                              .replaceAll('&nbsp', '')
                              .replaceAll(';', '') .replaceAll('</p>', '').replaceAll('<p>', '')
                              ??
                                  "",
                          maxLines: 1,
                          style: AppFontStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w300,
                                  color: isLight
                                      ? Colors.black.withValues(alpha: 0.6)
                                      : Colors.white.withValues(alpha: 0.6))
                              .getFontStyle()),
                      appointModel.service != null
                          ? Container(
                              margin: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                  color:
                                      AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: AppColors.primary, width: 0.5)),
                              padding: EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 10),
                              child: Text(appointModel.service?.name ?? '',
                                  style: AppFontStyle(
                                          color: AppColors.primary,
                                          fontSize: 12)
                                      .getFontStyle()),
                            )
                          : Container(
                              margin: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                  color:
                                      AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: AppColors.primary, width: 0.5)),
                              padding: EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 10),
                              child: Text(appointModel.doctor?.type ?? '',
                                  style: AppFontStyle(
                                          color: AppColors.primary,
                                          fontSize: 12)
                                      .getFontStyle()),
                            )

                      // Wrap(
                      //   children: [
                      //     Container(
                      //       margin: EdgeInsets.all(4),
                      //       decoration: BoxDecoration(
                      //           color: AppColors.primary.withValues(alpha: 0.1),
                      //           borderRadius: BorderRadius.circular(10),
                      //           border: Border.all(
                      //               color: AppColors.primary, width: 0.5)),
                      //       padding: EdgeInsets.symmetric(
                      //           vertical: 4, horizontal: 10),
                      //       child: Text('Service',
                      //           style: AppFontStyle(
                      //                   color: AppColors.primary, fontSize: 12)
                      //               .getFontStyle()),
                      //     )
                      //   ],
                      // ),
                    ],
                  ),
                ),
                // Icon(
                //   Icons.arrow_forward,
                //   color: isLight ? Colors.black : Colors.white,
                //   size: 28,
                // )
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: isLight
                          ? Colors.black.withValues(alpha: 0.4)
                          : Colors.white.withValues(alpha: 0.4),
                    ),
                    Text(
                        appointModel.service != null
                            ? (appointModel.service?.business?.address ?? "")
                            : appointModel.doctor?.address ?? "",
                        maxLines: 1,
                        style: AppFontStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w300,
                                color: isLight
                                    ? Colors.black.withValues(alpha: 0.6)
                                    : Colors.white.withValues(alpha: 0.6))
                            .getFontStyle())
                  ],
                ),
                SizedBox(width: 15),
                Row(
                  children: [
                    Icon(
                      Icons.watch_later_outlined,
                      color: AppColors.primary,
                      size: 18,
                    ),
                    SizedBox(width: 4),
                    if (appointModel.date != null)
                      Text(
                          '${DateFormat('E-d MMM').format(DateTime.parse(appointModel.date!))} - ',
                          style: AppFontStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.primary)
                              .getFontStyle()),
                    if (appointModel.time != null)
                      Text(toAmPmNoIntl(appointModel.time!),
                          style: AppFontStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.primary)
                              .getFontStyle())
                  ],
                ),
                SizedBox(width: 15),
              ],
            ),
            if (appointModel.status?.id == 1 || appointModel.status?.id == 3)
              Align(
                alignment: langCode == 'ar'
                    ? Alignment.bottomLeft
                    : Alignment.bottomRight,
                child: GWidgetButton(
                  backgroundColor: Colors.transparent,
                  border: Border.all(color: AppColors.redColor, width: 0.5),
                  width: 80,
                  heigth: 35,
                  raduis: 5,
                  isLoading: deleteLoading,
                  colorText: isLight ? Colors.black45 : Colors.white60,
                  widget: Icon(Icons.delete,
                      color: AppColors.redColor.withValues(alpha: 0.6)),
                  text: S.of(context).Cancel,
                  onPressed: () async {
                    final delete = await confirmDeleteAppointment(context);
                    if (delete) {
                      context.read<AppointBloc>().add(DeclineAppointEvent(
                          declineAppointParameters: DeclineAppointParameters(
                              appointID: appointModel.id ?? -1)));
                      if (appointModel.service?.business?.type ==
                              'home_services' &&
                          appointModel.service?.business?.distinct == '1' &&
                          (appointModel.service?.providerPhone?.isNotEmpty ??
                              false)) {
                        String formatted = '';
                        if (appointModel.time != null) {
                          final time24 = appointModel.time!;
                          final dateTime =
                              DateFormat('HH:mm:ss', 'en').parse(time24);
                          formatted =
                              DateFormat('h:mm a', 'en').format(dateTime);
                        } else {
                          formatted = 'لا يوجد وقت محدد';
                        }
                        await GFunPhone(
                                phoneNumber:
                                    appointModel.service!.providerPhone!)
                            .openWhatsApp(message: '''
السّلام عليكم ورحمة الله وبركاته،

نفيدكم بأنه **تم إلغاء الحجز** في التاريخ الموافق
${DateFormat('yyyy-MM-dd', 'en').format(DateTime.parse(appointModel.date ?? DateTime.now().toIso8601String()))}
في تمام الساعة $formatted.

يرجى التكرّم بتأكيد استلام هذه الرسالة، علمًا بأن الحجز المذكور أعلاه أصبح لاغيًا ولا يترتّب عليه أي التزام.

مع خالص الشكر والتقدير.
''');
                      }
                    }
                  },
                ),
              )
          ],
        ),
      ),
    );
  }
}

String toAmPmNoIntl(String input) {
  String norm(String s) {
    const ar = '٠١٢٣٤٥٦٧٨٩', en = '0123456789';
    final map = {for (var i = 0; i < 10; i++) ar[i]: en[i]};
    return s.split('').map((c) => map[c] ?? c).join();
  }

  final cleaned = norm(input).replaceAll(RegExp(r'[^0-9:]'), '');
  final h = int.parse(cleaned.split(':').first);
  final isPm = h >= 12;
  final hour12 = (h % 12 == 0) ? 12 : h % 12;
  return '$hour12 ${isPm ? 'PM' : 'AM'}';
}
