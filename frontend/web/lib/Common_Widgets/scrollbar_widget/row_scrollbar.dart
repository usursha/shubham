import 'package:flutter/material.dart';
import 'package:sized_context/sized_context.dart';

class CustomScrollPage extends StatefulWidget {
  final Widget child;
  final ScrollController controller;

  const CustomScrollPage({super.key, required this.child, required this.controller});

  @override
  State<CustomScrollPage> createState() => _CustomScrollPageState();
}

class _CustomScrollPageState extends State<CustomScrollPage> {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Expanded(child: widget.child),
        // ListView.builder(
        //   shrinkWrap: true,
        //   controller: widget.controller,
        //   itemCount: 50,
        //   itemBuilder: (context, index) => ListTile(
        //     title: Text('List Item ${index + 1}'),
        //   ),
        // ),
        SizedBox(height: context.heightPx, width: context.widthPx, child: widget.child),
        MyCustomScrollbar(
          scrollController: widget.controller,
        ),
      ],
    );
  }
}

class MyCustomScrollbar extends StatefulWidget {
  final ScrollController scrollController;
  final double width;
  final Color trackColor;
  final Color thumbColor;

  const MyCustomScrollbar({
    super.key,
    required this.scrollController,
    this.width = 12.0,
    this.trackColor = Colors.black26,
    this.thumbColor = Colors.blueGrey,
  });

  @override
  State<MyCustomScrollbar> createState() => _MyCustomScrollbarState();
}

class _MyCustomScrollbarState extends State<MyCustomScrollbar> {
  double _thumbHeight = 0.0;
  double _thumbTopMargin = 0.0;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_updateThumb);
    // Use a post-frame callback to ensure metrics are available initially.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _updateThumb();
      }
    });
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_updateThumb);
    super.dispose();
  }

  void _updateThumb() {
    final scrollMetrics = widget.scrollController.position;
    if (!mounted || !scrollMetrics.hasContentDimensions) {
      // If there's no content or metrics, the thumb should not be visible.
      if (_thumbHeight != 0) setState(() => _thumbHeight = 0);
      return;
    }

    final double maxScroll = scrollMetrics.maxScrollExtent;
    final double viewportDimension = scrollMetrics.viewportDimension;

    // <-- FIX #1: The track's height is the viewport height.
    // Don't use `context.size.height` as it can be zero or unconstrained.
    // `viewportDimension` is the reliable height of the visible list area.
    final double trackHeight = viewportDimension;

    final double totalContentHeight = maxScroll + viewportDimension;
    final double newThumbHeight = trackHeight * (viewportDimension / totalContentHeight);

    // Hide thumb if content is smaller than the viewport.
    if (viewportDimension >= totalContentHeight) {
      if (_thumbHeight != 0) setState(() => _thumbHeight = 0);
      return;
    }

    final double newThumbTopMargin = (trackHeight - newThumbHeight) * (scrollMetrics.pixels / maxScroll);

    // Update state only if values have changed to avoid unnecessary rebuilds.
    if (newThumbHeight != _thumbHeight || newThumbTopMargin != _thumbTopMargin) {
      setState(() {
        _thumbHeight = newThumbHeight;
        _thumbTopMargin = newThumbTopMargin;
      });
    }
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final scrollMetrics = widget.scrollController.position;
    if (!scrollMetrics.hasContentDimensions || _thumbHeight == 0) return;

    final trackHeight = scrollMetrics.viewportDimension;
    final double scrollDelta = details.delta.dy * (scrollMetrics.maxScrollExtent / (trackHeight - _thumbHeight));

    widget.scrollController.jumpTo(
      (scrollMetrics.pixels + scrollDelta).clamp(0.0, scrollMetrics.maxScrollExtent),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_thumbHeight <= 0) {
      return const SizedBox.shrink(); // Hide if not scrollable.
    }

    return GestureDetector(
      onVerticalDragUpdate: _onDragUpdate,
      child: Container(
        width: widget.width,
        color: widget.trackColor,
        child: Stack(
          children: [
            Positioned(
              top: _thumbTopMargin.clamp(0.0, double.infinity),
              child: Container(
                width: widget.width,
                height: _thumbHeight,
                decoration: BoxDecoration(
                  color: widget.thumbColor,
                  borderRadius: BorderRadius.all(Radius.circular(widget.width / 2)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
