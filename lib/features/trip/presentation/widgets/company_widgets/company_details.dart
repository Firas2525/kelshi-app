import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../healthcare/presentation/screens/clinic_info_scr.dart';
import '../../../data/models/company_model.dart';

class CompanyDetails extends StatefulWidget {
  const CompanyDetails({super.key, required this.company});

  final CompanyModel company;

  @override
  State<CompanyDetails> createState() => _CompanyDetailsState();
}

class _CompanyDetailsState extends State<CompanyDetails> {


  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 20,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSize(
                  duration: Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: InkWell(

                    child: Text(
                      widget.company.name,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: isLight ? Colors.black : Colors.white),
                      overflow: TextOverflow.visible,
                      maxLines:  null ,
                    ),
                  ),
                ),
              ],
            )),
        SizedBox(
          height: 5,
        ),
        Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child:
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  ImgAsset.locationIcon,
                  color: AppColors.primary,
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.company.address
                        .toString()
                        .replaceAll('&nbsp', '')
                        .replaceAll("</p>", '')
                        .replaceAll('<p>', '')
                        .replaceAll(';', ''),
                    style: TextStyle(
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.primary,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                    softWrap: true,
                    maxLines: null, // يسمح بعدد غير محدود من الأسطر
                  ),
                ),
              ],
            )


            ),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              S.of(context).Description,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
              overflow: TextOverflow.ellipsis,
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              widget.company.description
                  .toString()
                  .replaceAll('&nbsp', '\n')
                  .replaceAll(';', ''),
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: isLight
                      ? Colors.black.withOpacity(0.6)
                      : Colors.white.withOpacity(0.6)),
            )),
        SizedBox(
          height: 5,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
        SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
