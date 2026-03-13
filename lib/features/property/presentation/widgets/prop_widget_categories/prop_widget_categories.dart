import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../home/data/models/category_model.dart';
import 'prop_widget_cat_item.dart';

class PropWidgetCategories extends StatelessWidget {
  const PropWidgetCategories(
      {super.key,
      required this.isCategoriesLoading,
      required this.categories,
      required this.onPressed});

  final bool isCategoriesLoading;
  final Function(String title) onPressed;
  final Map<String, List<CategoryModel>> categories;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: GWidgetLoading(
      isLoading: isCategoriesLoading,
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 30),
        children: categories.entries.map(
          (entry) {
            // final title = entry.key
            //     .replaceAll("_", " ")
            //     .split(" ")
            //     .map((word) => word.isEmpty
            //         ? ""
            //         : word[0].toUpperCase() + word.substring(1).toLowerCase())
            //     .join(" ");
            final items = entry.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 26, right: 26),
                  child: Text(
                    entry.key,
                    style:
                        AppFontStyle(fontWeight: FontWeight.bold, fontSize: 16)
                            .getFontStyle(),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                PropWidgetCatItem(items: items, onPressed: onPressed),
                SizedBox(
                  height: 25,
                ),
              ],
            );
          },
        ).toList(),
      ),
    ));
  }
}
