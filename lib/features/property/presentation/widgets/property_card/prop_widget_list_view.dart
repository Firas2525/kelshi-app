import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_infinit_list.dart';
import '../../../../../generated/l10n.dart';
import '../../../../home/data/models/category_model.dart';
import '../../../../home/data/models/prop_model/prop_model.dart';
import '../prop_widget_categories/prop_widget_categories.dart';
import 'property_widget_card.dart';

class PropWidgetListView extends StatelessWidget {
  const PropWidgetListView(
      {super.key,
      this.search,
      required this.propList,
      this.isScroll = true,
      this.isList = true,
      required this.isLoading,
      this.onCatePressed,
      this.categories,
      this.isExpanded = true,
      required this.isEnd,
      required this.onEnd});
  final String? search;
  final List<PropModel> propList;
  final bool isLoading;
  final bool isList;
  final bool isScroll;
  final bool isEnd;
  final Function() onEnd;
  final Function(String title)? onCatePressed;
  final Map<String, List<CategoryModel>>? categories;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    List<PropModel> propListUpdated = List.from(propList);
    if (search != null) {
      propListUpdated.removeWhere((element) {
        bool isTtile = element.name?.contains(search!) ?? false;
        bool categoty = element.category?.name?.contains(search!) ?? false;
        bool subCategoty =
            element.subCategory?.name?.contains(search!) ?? false;
        bool city = element.city?.name?.contains(search!) ?? false;
        bool company = element.company?.name?.contains(search!) ?? false;
        bool location = element.location?.contains(search!) ?? false;
        if (isTtile || categoty || subCategoty || city || company || location) {
          return false;
        }
        return true;
      });
    }
    return isList
        ? isExpanded
            ? Expanded(
                child: _ListWidget(
                    isLoading: isLoading,
                    propList: propList,
                    isScroll: isScroll,
                    isEnd: isEnd,
                    onEnd: onEnd,
                    propListUpdated: propListUpdated))
            : _ListWidget(
                isLoading: isLoading,
                propList: propList,
                isScroll: isScroll,
                isEnd: isEnd,
                onEnd: onEnd,
                propListUpdated: propListUpdated)
        : PropWidgetCategories(
            isCategoriesLoading: isLoading,
            categories: categories ?? {},
            onPressed: onCatePressed ?? (title) => null);
  }
}

class _ListWidget extends StatelessWidget {
  const _ListWidget(
      {required this.isLoading,
      required this.propList,
      required this.isScroll,
      required this.propListUpdated,
      required this.onEnd,
      required this.isEnd});
  final bool isLoading;
  final List<PropModel> propList;
  final bool isScroll;
  final List<PropModel> propListUpdated;
  final Function() onEnd;
  final bool isEnd;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return isLoading && propList.isEmpty
        ? SizedBox(
            child:
                Center(child: GWidgetLoadingCircle(color: AppColors.primary)))
        : Padding(
            padding: EdgeInsets.only(top: 15, left: 10, right: 10),
            child: propList.isEmpty
                ? Column(
                    children: [
                      SizedBox(height: 20),
                      Icon(Icons.hourglass_empty,
                          size: 35,
                          color: isLight ? Colors.black54 : Colors.white60),
                      SizedBox(height: 15),
                      Text(S.of(context).NoItemsYet,
                          style: AppFontStyle(
                                  color:
                                      isLight ? Colors.black54 : Colors.white60,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400)
                              .getFontStyle())
                    ],
                  )
                : GWidgetInfinteList(
                    onEnd: onEnd,
                    isLoading: isLoading,
                    isScroll: isScroll,
                    items: List.generate(propListUpdated.length,
                        (index) => PropertyCard(prop: propListUpdated[index])),
                    isEnd: isEnd)
            //  ListView.builder(
            //     shrinkWrap: !isScroll,
            //     physics: isScroll ? null : NeverScrollableScrollPhysics(),
            //     itemCount: propListUpdated.length,
            //     itemBuilder: (context, index) {
            //       return PropertyCard(prop: propListUpdated[index]);
            //     })

            );
  }
}
