import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../generated/l10n.dart';
import '../../../healthcare/presentation/screens/clinic_info_scr.dart';
import 'feild_title_widget.dart';

class RequiredPrescriptionImage extends StatefulWidget {
  const RequiredPrescriptionImage({super.key, required this.images});
  final List<Map<String, dynamic>> images;
  @override
  State<RequiredPrescriptionImage> createState() =>
      _RequiredPrescriptionImageState();
}

class _RequiredPrescriptionImageState extends State<RequiredPrescriptionImage> {
  final ImagePicker _picker = ImagePicker();
  @override
  Widget build(BuildContext context) {
    return widget.images.isNotEmpty
        ? Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Divider(
                  color: borderPharColor.withOpacity(0.5),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              for (int i = 0; i < widget.images.length; i++)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FeildTitleWidget(
                        text: widget.images[i]['name'] +
                            " " +
                            S.of(context).requiredPrescriptionImage,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: GWidgetButton(
                              width: 600,
                              backgroundColor: Colors.white.withOpacity(0.75),
                              onPressed: () => _pickImageForIndex(i),
                              text: widget.images[i]['imageFile'] != null
                                  ? S.of(context).imageUploaded
                                  : S.of(context).uploadImage,
                              colorText: Colors.black,
                            ),
                          ),
                          // if image selected show thumbnail
                          if (widget.images[i]['imageFile'] != null)
                            Container(
                              width: 60,
                              height: 60,
                              margin: EdgeInsets.only(left: 12,right: 12),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  File(widget.images[i]['imageFile'].path),
                                  fit: BoxFit.cover,
                                  width: 60,
                                  height: 60,
                                ),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
            ],
          )
        : Container();
  }

  Future<void> _pickImageForIndex(int index) async {
    try {
      final XFile? picked = await _picker.pickImage(
          source: ImageSource.gallery, imageQuality: 85);
      if (picked != null) {
        setState(() {
          widget.images[index]['imageFile'] = picked;
        });
      }
    } catch (e) {
      print('$e');
    }
  }
}
