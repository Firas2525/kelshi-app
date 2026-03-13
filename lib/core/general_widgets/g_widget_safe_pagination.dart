import 'package:flutter/material.dart';
import '../../configs/app_colors.dart';
import 'g_widget_loading.dart';

/// A safe pagination widget that works in both scrolling and non-scrolling
/// contexts without causing unbounded layout or RenderViewport issues.
///
/// Usage:
/// - Provide [items] as list of Widgets to display.
/// - Set [isEnd] and [isLoading] and handle [onEnd] for loading more.
/// - Set [isGrid] for a grid layout.
class GWidgetSafePagination extends StatefulWidget {
  const GWidgetSafePagination({
    super.key,
    required this.items,
    required this.onEnd,
    required this.isLoading,
    required this.isEnd,
    this.isGrid = false,
    this.childAspectRatio = 0.8,
    this.isScroll = true,
    this.isReverse = false,
  });

  final List<Widget> items;
  final VoidCallback onEnd;
  final bool isLoading;
  final bool isEnd;
  final bool isGrid;
  final double childAspectRatio;
  final bool isScroll;
  final bool isReverse;

  @override
  State<GWidgetSafePagination> createState() => _GWidgetSafePaginationState();
}

class _GWidgetSafePaginationState extends State<GWidgetSafePagination> {
  ScrollController? _controller;

  @override
  void initState() {
    super.initState();
    _ensureController();
  }

  @override
  void didUpdateWidget(covariant GWidgetSafePagination oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isScroll != widget.isScroll) {
      // recreate or dispose controller based on new scroll state
      if (widget.isScroll) {
        _ensureController();
      } else {
        _controller?.dispose();
        _controller = null;
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _ensureController() {
    if (widget.isScroll && _controller == null) {
      _controller = ScrollController()
        ..addListener(() {
          // Only trigger when controller has valid metrics
          if (!_controller!.hasClients) return;
          final pos = _controller!.position;
          // guard against potential nulls
          if (pos.maxScrollExtent.isFinite && pos.maxScrollExtent >= 0) {
            if (pos.pixels >= (pos.maxScrollExtent - 100)) {
              if (!widget.isLoading && !widget.isEnd) {
                widget.onEnd();
              }
            }
          }
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GWidgetLoading(
      isLoading: widget.isLoading && widget.items.isEmpty,
      body: widget.isGrid ? _buildGrid() : _buildList(),
    );
  }

  Widget _buildGrid() {
    if (widget.isScroll) {
      return GridView.builder(
        controller: _controller,
        reverse: widget.isReverse,
        shrinkWrap: true,
        physics: widget.isScroll
            ? const AlwaysScrollableScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: widget.childAspectRatio,
        ),
        padding: EdgeInsets.zero,
        itemCount: widget.items.length + 1,
        itemBuilder: (context, index) {
          try {
            if (index == widget.items.length) {
              return (!widget.isEnd && widget.items.isNotEmpty)
                  ? Center(child: GWidgetLoadingCircle())
                  : const SizedBox.shrink();
            }
            final item = widget.items[index];
            return IntrinsicHeight(
              child: Align(
                alignment: Alignment.topCenter,
                child: item,
              ),
            );
          } catch (_) {
            // Guard: if a single item build fails, return an empty box to avoid layout breaking
            return const SizedBox.shrink();
          }
        },
      );
    }

    // Non-scrolling: render Column safely
    return LayoutBuilder(builder: (context, constraints) {
      final children = <Widget>[];
      children.addAll(widget.items);
      if (!widget.isEnd && widget.items.isNotEmpty) {
        children.add(Center(child: GWidgetLoadingCircle(color: AppColors.primary)));
      }

      final col = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: children,
      );

      if (constraints.maxHeight.isFinite) {
        return ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: col,
        );
      }

      return SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: col,
      );
    });
  }

  Widget _buildList() {
    if (widget.isScroll) {
      return ListView.builder(
        controller: _controller,
        padding: EdgeInsets.zero,
        reverse: widget.isReverse,
        shrinkWrap: true,
        physics: widget.isScroll
            ? const AlwaysScrollableScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        itemCount: widget.items.length + 1,
        itemBuilder: (context, index) {
          try {
            if (index == widget.items.length) {
              return (!widget.isEnd && widget.items.isNotEmpty)
                  ? Center(child: GWidgetLoadingCircle(color: AppColors.primary))
                  : const SizedBox.shrink();
            }
            final item = widget.items[index];
            return IntrinsicHeight(
              child: Align(
                alignment: Alignment.topCenter,
                child: item,
              ),
            );
          } catch (_) {
            return const SizedBox.shrink();
          }
        },
      );
    }

    // Non-scrolling: render safely with constraints
    return LayoutBuilder(builder: (context, constraints) {
      final children = <Widget>[];
      children.addAll(widget.items);
      if (!widget.isEnd && widget.items.isNotEmpty) {
        children.add(Center(child: GWidgetLoadingCircle(color: AppColors.primary)));
      }

      final col = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: children,
      );

      if (constraints.maxHeight.isFinite) {
        return ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: col,
        );
      }

      return SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: col,
      );
    });
  }
}
