import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_divider.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/core/utils/enums.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../generated/l10n.dart';
import '../../../property/data/models/prop_detail_model/prop_detail_model.dart';
import '../../../property/domain/usecases/get_prop_detail_uc.dart';
import '../../../property/presentation/controller/prop_bloc.dart';
import '../../../property/presentation/widgets/property_card/prop_card_widget_buttons.dart';
import '../../../property/presentation/widgets/property_card/prop_widget_save_icon.dart';
import '../screens/object_detail_screen.dart';
import 'obj_card_widget.dart';
import 'object_detail_widgets/obj_d_widget_des.dart';
import 'object_detail_widgets/obj_d_widget_images.dart';
import 'object_detail_widgets/obj_d_widget_title.dart';
import 'object_detail_widgets/object_detail_list_widgets/obj_detail_property.dart';

class ObjectDetailBody extends StatefulWidget {
  const ObjectDetailBody(
      {super.key,
      required this.objectID,
      required this.objectType,
      required this.propDetailModel,
      required this.isLaoding});
  final int objectID;
  final ObjectType objectType;
  final PropDetailModel propDetailModel;
  final bool isLaoding;

  @override
  State<ObjectDetailBody> createState() => _ObjectDetailBodyState();
}

class _ObjectDetailBodyState extends State<ObjectDetailBody> {
  final ScrollController scrollController = ScrollController();

  // 1) Key to find ObjDetailProperty in the tree
  final GlobalKey _detailsKey = GlobalKey();

  @override
  void initState() {
    context.read<PropBloc>().add(
          GetPropDetailEvent(
            getPropDetailParameters:
                GetPropDetailParameters(propID: widget.objectID),
          ),
        );
    super.initState();
  }

  // 2) Helper to scroll to ObjDetailProperty
  Future<void> _scrollToDetails() async {
    final ctx = _detailsKey.currentContext;
    if (ctx == null) return;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
      alignment: 0.0, // 0.0 = top, 1.0 = bottom
      alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: GWidgetLoading(
        isLoading: widget.isLaoding,
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // 3) Attach controller to the OUTER ListView (the only scrollable one)
            ListView(
              controller: scrollController,
              children: [
                ObjDWidgetImages(
                  objectType: ObjectType.property,
                  saveWidget: PropWidgetSaveIcon(
                      propID: widget.propDetailModel.property?.id ?? -1),
                  videos: (widget.propDetailModel.property?.videos) ?? [],
                  images: (widget.propDetailModel.property?.images) ?? [],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ListView(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(), // inner list stays static
                    children: [
                      ObjDWidgetTitle(
                        // 4) Call the helper on tap
                        onClickLocation: _scrollToDetails,

                        price: widget.propDetailModel.property?.price,
                        maxPrice: widget.propDetailModel.property?.maxPrice,
                        minPrice: widget.propDetailModel.property?.minPrice,
                        priceType: widget.propDetailModel.property?.priceType,

                        area: widget.propDetailModel.property?.area,
                        title: widget.propDetailModel.property?.name ?? '',
                        location:
                            widget.propDetailModel.property?.location ?? '',
                        bathrooms:
                            widget.propDetailModel.property?.bathroomsCount,
                        bedrooms:
                            widget.propDetailModel.property?.bedroomsCount,
                        onCurrencyChanged: () {
                          context.read<PropBloc>().add(
                                GetPropDetailEvent(
                                  getPropDetailParameters:
                                      GetPropDetailParameters(
                                          propID: widget.objectID),
                                ),
                              );
                        },
                      ),

                      if ((widget.propDetailModel.property?.description.toString()
                          .replaceAll('&nbsp', ' ')
                          .replaceAll(';', '') ?? '')
                          .isNotEmpty)
                        ObjDWidgetDes(
                            description:
                                widget.propDetailModel.property!.description!.toString()
                                    .replaceAll('&nbsp', ' ')
                                    .replaceAll(';', '')),

                      // 5) Give the target widget the key
                      ObjDetailProperty(
                        key: _detailsKey,
                        features:
                            widget.propDetailModel.property?.amenities ?? [],
                        agent: widget.propDetailModel.property?.agent,
                        lan: widget.propDetailModel.property?.lng,
                        lat: widget.propDetailModel.property?.lat,
                        company: widget.propDetailModel.property?.company,
                      ),

                      if (widget.propDetailModel.related?.isNotEmpty ?? false)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const GWidgetDivider(height: 40),
                            Text(
                              S.of(context).SuggestedPropertiesForYou,
                              style: AppFontStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ).getFontStyle(),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              height: 260,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    widget.propDetailModel.related?.length ?? 0,
                                itemBuilder: (context, index) {
                                  return Container(
                                    width: 188,
                                    margin: const EdgeInsets.only(right: 20),
                                    child: ObjCardWidget(
                                      id: widget.propDetailModel.related?[index]
                                              .id ??
                                          -1,
                                      title: widget.propDetailModel
                                              .related?[index].name ??
                                          '',
                                      price: widget.propDetailModel
                                              .related?[index].price ??
                                          '',
                                      address: widget.propDetailModel
                                              .related?[index].area ??
                                          '',
                                      bedrooms: widget.propDetailModel
                                              .related?[index].bedroomsCount ??
                                          0,
                                      bathrrooms: widget.propDetailModel
                                              .related?[index].bathroomsCount ??
                                          0,
                                      phone: widget.propDetailModel
                                          .related?[index].company?.phone,
                                      imgPath: widget.propDetailModel
                                          .related?[index].images?.firstOrNull,
                                      onPress: () async {
                                        Navigator.pushNamed(
                                          context,
                                          ObjectDetailScreen.route,
                                          arguments: ObjectDetailArgu(
                                            id: widget.propDetailModel
                                                    .related?[index].id ??
                                                -1,
                                            objectType: ObjectType.property,
                                          ).toArgu(),
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 60),
              ],
            ),

            if (widget.propDetailModel.property?.company?.phone != null)
              SafeArea(
                child: PropCardWidgetButtons(
                  height: 50,
                  id: widget.propDetailModel.property?.id ?? -1,
                  phone: widget.propDetailModel.property!.company!.phone!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
