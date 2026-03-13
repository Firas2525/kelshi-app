import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/presentation/controller/home_bloc.dart';
import '../../../../../core/params/params_model.dart';
import '../../../../home/data/models/category_model.dart';
import 'prop_widget_cat_photo.dart';

class PropWidgetCatItem extends StatelessWidget {
  const PropWidgetCatItem(
      {super.key, required this.items, required this.onPressed});
  final List<CategoryModel> items;
  final Function(String item) onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 18),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return InkWell(
              onTap: () {
                context.read<HomeBloc>().add(GetPropEvent(
                    getPropParamters: GetPropParamters(
                        paramsModel: const ParamsModel(
                            isEnd: false, page: 1, rowCount: null),
                        status: items[index].status,
                        propertyTypes: items[index].propertyType == null
                            ? null
                            : [items[index].propertyType!],
                        offeringType: items[index].offeringType)));
                onPressed((items[index].name ?? ''));
              },
              child: PropWidgetCatPhoto(itemImage: items[index].image));
        },
      ),
    );
  }
}
