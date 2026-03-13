import 'package:flutter/material.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/enums.dart';
import '../../../../home/data/models/prop_model/prop_model.dart';
import '../../../../products/presentation/screens/object_detail_screen.dart';
import 'prop_card_widegt_content.dart';
import 'prop_card_widget_buttons.dart';
import 'prop_card_widget_images.dart';

class PropertyCard extends StatefulWidget {
  final PropModel prop;

  const PropertyCard({super.key, required this.prop});

  @override
  State<PropertyCard> createState() => _PropertyCardState();
}

class _PropertyCardState extends State<PropertyCard> {
  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, ObjectDetailScreen.route,
            arguments: ObjectDetailArgu(
                    id: widget.prop.id ?? -1, objectType: ObjectType.property)
                .toArgu());
      },
      child: Container(
        padding: EdgeInsets.only(bottom: 10),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.all(12),
          color: isLight ? Colors.white : Colors.white12,
          elevation: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PropCardWidgetImages(propModel: widget.prop),
              PropCardWidegtContent(propModel: widget.prop),
              const Divider(height: 1),
              if (widget.prop.company?.phone != null)
                PropCardWidgetButtons(
                  phone: widget.prop.company!.phone!,                  
                  id: widget.prop.id ?? -1,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
