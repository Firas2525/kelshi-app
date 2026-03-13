import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';
import 'g_widget_loading.dart';

class GWidgetInfinteList extends StatefulWidget {
  const GWidgetInfinteList(
      {super.key,
      required this.onEnd,
      required this.isLoading,
      required this.items,
      required this.isEnd,
      this.isGrid = false,
      this.childAspectRatio = 0.8,
      this.isReverse = false,
      required this.isScroll});
  final Function() onEnd;
  final bool isLoading;
  final List<Widget> items;
  final bool isEnd;
  final bool isGrid;
  final double childAspectRatio;
  final bool isScroll;
  final bool isReverse;

  @override
  State<GWidgetInfinteList> createState() => _GWidgetInfinteListState();
}

class _GWidgetInfinteListState extends State<GWidgetInfinteList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!widget.isLoading && !widget.isEnd) {
          widget.onEnd();
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GWidgetLoading(
      isLoading: widget.isLoading && widget.items.isEmpty,
      body: widget.isGrid
          ? GridView.builder(
              shrinkWrap: !widget.isScroll,
              physics: widget.isScroll ? null : NeverScrollableScrollPhysics(),
              reverse: widget.isReverse,
              controller: _scrollController,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: widget.childAspectRatio,
              ),
              itemCount: widget.items.length + 1,
              padding: const EdgeInsets.all(0),
              itemBuilder: (context, index) {
                if (index == widget.items.length) {
                  if (!widget.isEnd && widget.items.isNotEmpty) {
                    return Center(child: GWidgetLoadingCircle());
                  }
                  return SizedBox();
                }
                return widget.items[index];
              },
            )
          : ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: !widget.isScroll,
              physics: widget.isScroll ? null : NeverScrollableScrollPhysics(),
              reverse: widget.isReverse,
              controller: _scrollController,
              itemCount: widget.items.length + 1,
              itemBuilder: (context, index) {
                if (index == widget.items.length) {
                  if (!widget.isEnd && widget.items.isNotEmpty) {
                    return Center(
                        child: GWidgetLoadingCircle(
                      color: AppColors.primary,
                    ));
                  }
                  return SizedBox();
                }
                return widget.items[index];
              }),
    );
  }
}
