import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/latest_search_model.dart';
import '../../data/models/popular_search_model.dart';

class SearchWidgetLatestPop extends StatelessWidget {
  const SearchWidgetLatestPop(
      {super.key,
      required this.latest,
      required this.popular,
      required this.isLatestLoading,
      required this.isPopularLoading,
      required this.onSearch});
  final List<LatestSearchModel> latest;
  final List<PopularSearchModel> popular;
  final bool isLatestLoading;
  final bool isPopularLoading;
  final Function(String keyword) onSearch;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return SingleChildScrollView(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Image.asset(ImgAsset.starIcon, width: 25),
                SizedBox(width: 10),
                Text(S.of(context).PopularSearches,
                    style: AppFontStyle(
                            color: isLight ? Colors.black : Colors.white,
                            fontSize: 15)
                        .getFontStyle())
              ]),
              SizedBox(height: 18),
              GWidgetLoading(
                  isLoading: isPopularLoading,
                  body: popular.isEmpty
                      ? Center(
                          child: Text(
                          S.of(context).NoPopularSearchYet,
                          style: AppFontStyle(
                                  color:
                                      isLight ? Colors.black54 : Colors.white60,
                                  fontSize: 16)
                              .getFontStyle(),
                        ))
                      : Wrap(
                          crossAxisAlignment: WrapCrossAlignment.start,
                          children: List.generate(
                              popular.length,
                              (index) => InkWell(
                                    onTap: () {
                                      onSearch(popular[index].keyword ?? '');
                                    },
                                    child: Container(
                                      margin:
                                          EdgeInsets.only(right: 8, bottom: 8),
                                      decoration: BoxDecoration(
                                          color: isLight
                                              ? Colors.white
                                              : Colors.white24,
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 6.5),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Image.asset(
                                            ImgAsset.diagramIcon,
                                            width: 25,
                                            color: isLight
                                                ? Colors.black87
                                                : Colors.white70,
                                          ),
                                          SizedBox(width: 10),
                                          Text(popular[index].keyword ?? '',
                                              style: AppFontStyle(
                                                      color: isLight
                                                          ? Colors.black87
                                                          : Colors.white70,
                                                      fontSize: 13.5)
                                                  .getFontStyle())
                                        ],
                                      ),
                                    ),
                                  )))),
            ],
          ),
        ),
        GWidgetDivider(),
        if (App.userModel.token != null)
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(S.of(context).LatestSearch,
                style: AppFontStyle(fontSize: 14).getFontStyle()),
          ),
        if (App.userModel.token != null)
          GWidgetLoading(
            isLoading: isLatestLoading,
            body: latest.isEmpty
                ? Center(
                    child: Text(
                    S.of(context).NoLatestSearch,
                    style: AppFontStyle(
                            color: isLight ? Colors.black54 : Colors.white60,
                            fontSize: 16)
                        .getFontStyle(),
                  ))
                : Column(
                    children: List.generate(
                        latest.length,
                        (index) => InkWell(
                              onTap: () {
                                onSearch(latest[index].keyword ?? '');
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 6.5, horizontal: 28),
                                width: double.infinity,
                                color: isLight ? Colors.white : Colors.white24,
                                child: Row(
                                  children: [
                                    Image.asset(
                                      ImgAsset.searchIcon,
                                      color: isLight
                                          ? Colors.black87
                                          : Colors.white70,
                                      width: 28,
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Text(latest[index].keyword ?? '',
                                          style: AppFontStyle(
                                                  color: isLight
                                                      ? Colors.black87
                                                      : Colors.white70,
                                                  fontSize: 14)
                                              .getFontStyle(),
                                      overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ))),
          )
      ]),
    );
  }
}
