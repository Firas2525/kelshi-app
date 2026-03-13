import 'package:flutter/material.dart';
import '../../../../configs/app_font_style.dart';
import '../widgets/hs_provider_widgets/hs_provider_widget_reviews.dart';
import '../widgets/hs_provider_widgets/hs_provider_widget_top.dart';

class HsProviderScr extends StatefulWidget {
  const HsProviderScr({super.key});

  @override
  State<HsProviderScr> createState() => _HsProviderScrState();
}

class _HsProviderScrState extends State<HsProviderScr> {
  int pickedNaviIndex = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: pickedNaviIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPickedNavi(int index) {
    setState(() => pickedNaviIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            HsProviderWidgetTop(
              onPickedNavi: _onPickedNavi,
              pickedNaviIndex: pickedNaviIndex,
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  // when user swipes horizontally
                  setState(() => pickedNaviIndex = index);
                },
                children: [
                  // 0: Services
                  ListView.builder(
                    itemCount: 12,
                    padding: const EdgeInsets.all(20),
                    itemBuilder: (context, index) {
                      return SizedBox();
                      //const HsProviderWidgetCard();
                    },
                  ),

                  // 1: Reviews
                  const HsProviderWidgetReviews(),

                  // 2: Description
                  Opacity(
                    opacity: 0.4,
                    child: Container(
                      padding:
                          const EdgeInsets.only(top: 20, left: 20, right: 20),
                      child: Text(
                        "Lorem Ipsum is simply dummy text of the printing and "
                        "typesetting indust Lorem Ipsum has been the industry's "
                        "standard dummy text ever since the 1500s, when an "
                        "unknown printer took a galley of type and scrambl it "
                        "to make a type specimen book. It has survived not only "
                        "five centuries but also the leap into electronic "
                        "typesetting, remaining essentially unchanged. "
                        "It was popularised in the 1960s with the release of "
                        "Letraset sheets containing Lorem Ipsum passages, and "
                        "more recently with desktop",
                        style: AppFontStyle().getFontStyle(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
