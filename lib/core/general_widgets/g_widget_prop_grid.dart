import 'package:flutter/material.dart';

import '../../features/home/data/models/prop_model/prop_model.dart';
import '../../features/products/presentation/screens/object_detail_screen.dart';
import '../../features/products/presentation/widgets/obj_card_widget.dart';
import '../../features/property/data/models/prop_detail_model/related.dart';
import '../utils/enums.dart';
import 'g_widget_loading.dart';

class GWidgetPropGrid extends StatelessWidget {
  const GWidgetPropGrid(
      {super.key,
      required this.propList,
      required this.isLoading,
      this.related,
      this.isScroll = false,
      this.search});
  final List<PropModel> propList;
  final List<Related>? related;
  final String? search;
  final bool isLoading;
  final bool isScroll;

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

    // return GWidgetLoading(
    //     isLoading: isLoading,
    //     body: Padding(
    //       padding: EdgeInsets.only(left: 5, right: 5, bottom: 10),
    //       child: ListView.builder(
    //           physics: isScroll ? null : NeverScrollableScrollPhysics(),
    //           shrinkWrap: !isScroll,
    //           padding: const EdgeInsets.all(10),
    //           itemCount: related != null ? related!.length : propList.length,
    //           itemBuilder: (context, index) {
    //             return ObjCardWidget(
    //                 title: related != null
    //                     ? related![index].name ?? ''
    //                     : propList[index].name ?? '',
    //                 price: related != null
    //                     ? related![index].price ?? ''
    //                     : propList[index].price ?? '',
    //                 address: related != null
    //                     ? related![index].area ?? ''
    //                     : propList[index].location ?? '',
    //                 bedrooms: related != null
    //                     ? related![index].bedroomsCount ?? 0
    //                     : propList[index].bedroomsCount ?? 0,
    //                 bathrrooms: related != null
    //                     ? related![index].bathroomsCount ?? 0
    //                     : propList[index].bathroomsCount ?? 0,
    //                 imgPath: related != null
    //                     ? related![index].images?.firstOrNull
    //                     : propList[index].images?.firstOrNull,
    //                 id: related != null
    //                     ? related![index].id ?? -1
    //                     : propList[index].id ?? -1,
    //                 phone: propList[index].company?.phone,
    //                 onPress: () async {
    //                   Navigator.pushNamed(context, ObjectDetailScreen.route,
    //                       arguments: ObjectDetailArgu(
    //                               id: propList[index].id ?? -1,
    //                               objectType: ObjectType.property)
    //                           .toArgu());
    //                 });
    //           }),
    //     ));
    return GWidgetLoading(
      isLoading: isLoading,
      body: Padding(
        padding: EdgeInsets.only(left: 5, right: 5, bottom: 10),
        child: GridView.builder(
          physics: isScroll ? null : NeverScrollableScrollPhysics(),
          shrinkWrap: !isScroll,
          padding: const EdgeInsets.all(10),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 20,
              childAspectRatio: 0.62),
          itemCount: related != null ? related!.length : propListUpdated.length,
          itemBuilder: (context, index) {
            return ObjCardWidget(
                title: related != null
                    ? related![index].name ?? ''
                    : propListUpdated[index].name ?? '',
                price: related != null
                    ? related![index].price ?? ''
                    : propListUpdated[index].price ?? '',
                address: related != null
                    ? related![index].area ?? ''
                    : propListUpdated[index].location ?? '',
                bedrooms: related != null
                    ? related![index].bedroomsCount ?? 0
                    : propListUpdated[index].bedroomsCount ?? 0,
                bathrrooms: related != null
                    ? related![index].bathroomsCount ?? 0
                    : propListUpdated[index].bathroomsCount ?? 0,
                imgPath: related != null
                    ? related![index].images?.firstOrNull
                    : propListUpdated[index].images?.firstOrNull,
                id: related != null
                    ? related![index].id ?? -1
                    : propListUpdated[index].id ?? -1,
                phone: propListUpdated[index].company?.phone,
                onPress: () async {
                  Navigator.pushNamed(context, ObjectDetailScreen.route,
                      arguments: ObjectDetailArgu(
                              id: propListUpdated[index].id ?? -1,
                              objectType: ObjectType.property)
                          .toArgu());
                });
          },
        ),
      ),
    );
  }
}
