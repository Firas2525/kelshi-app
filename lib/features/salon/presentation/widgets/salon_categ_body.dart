import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/filters/domain/usecases/get_sub_categories_uc.dart';
import 'package:super_app/features/salon/presentation/controller/salon_bloc.dart';

import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/params/params_model.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
import '../../../home/data/models/prop_model/sub_category.dart';
import '../../../home/domain/usecases/get_salons_uc.dart';

class SalonCategBody extends StatefulWidget {
  const SalonCategBody(
      {super.key,
      required this.loading,
      required this.subCategories,
      required this.onCategoryPicked});
  final bool loading;
  final List<SubCategory> subCategories;
  final Function(GetSalonsParameters parameters, {String? title})
      onCategoryPicked;

  @override
  State<SalonCategBody> createState() => _SalonCategBodyState();
}

class _SalonCategBodyState extends State<SalonCategBody> {
  @override
  void initState() {
    context.read<SalonBloc>().add(GetSalonCategoriesEvent(
        getSubCategoriesParameters: GetSubCategoriesParameters(categoryID: 3)));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 25),
              Text(S.of(context).Services,
                  style: AppFontStyle(fontSize: 19, fontWeight: FontWeight.bold)
                      .getFontStyle()),
              SizedBox(height: 10),
              GWidgetLoading(
                isLoading: widget.loading,
                body: Padding(
                  padding: EdgeInsets.all(15),
                  child: GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 0.86,
                    crossAxisSpacing: 40,
                    mainAxisSpacing: 40,
                    children: List.generate(
                        widget.subCategories.length,
                        (index) => GestureDetector(
                              onTap: () async {
                                GetSalonsParameters getSalonsParameters =
                                    GetSalonsParameters(
                                  paramsModel: ParamsModel(
                                    objectType: ObjectType.salon,
                                    isEnd: false,
                                    page: 1,
                                    subCategoryID:
                                        widget.subCategories[index].id,
                                  ),
                                );
                                widget.onCategoryPicked(getSalonsParameters,
                                    title: widget.subCategories[index].name);
                              },
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: isLight
                                              ? Colors.grey
                                                  .withValues(alpha: 0.5)
                                              : Colors.white12,
                                          image: widget.subCategories[index]
                                                      .image ==
                                                  null
                                              ? null
                                              : DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: NetworkImage(widget
                                                      .subCategories[index]
                                                      .image!)),
                                          borderRadius:
                                              BorderRadius.circular(15)),
                                      child: widget
                                                  .subCategories[index].image ==
                                              null
                                          ? Icon(Icons.design_services_outlined,
                                              color: AppColors.primary)
                                          : null,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(widget.subCategories[index].name ?? '',
                                      textAlign: TextAlign.center,
                                      maxLines: 1,
                                      style: AppFontStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600)
                                          .getFontStyle())
                                ],
                              ),
                            )),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
