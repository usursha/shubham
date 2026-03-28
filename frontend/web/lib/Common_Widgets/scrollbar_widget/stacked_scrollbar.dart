import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';

class StackedScrollbar extends StatelessWidget {
  final Widget child;
  final ScrollController controller;
  const StackedScrollbar({super.key, required this.child, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // The scrollable content takes up the remaining space.
        child,
        // Our custom scrollbar widget.
        Positioned(
          right: 0,
          child: MyCustomScrollbar(
            trackHeight: 410,
            scrollController: controller,
            width: 20,
            thumbRadius: Radius.circular(4),
            trackColor: ColorWrapper.searchBackgroundColor,
            thumbColor: ColorWrapper.onLayerPrimary,
          ),
        ),
      ],
    );
  }
}

// This is the custom scrollbar widget.
class MyCustomScrollbar extends StatefulWidget {
  final ScrollController scrollController;
  final double width;
  final double trackHeight;
  final Color trackColor;
  final Color thumbColor;
  final Radius thumbRadius;

  const MyCustomScrollbar({
    super.key,
    required this.scrollController,
    this.width = 12.0,
    this.trackHeight = double.infinity,
    this.trackColor = Colors.black26,
    this.thumbColor = Colors.blueGrey,
    this.thumbRadius = const Radius.circular(6.0),
  });

  @override
  State<MyCustomScrollbar> createState() => _MyCustomScrollbarState();
}

class _MyCustomScrollbarState extends State<MyCustomScrollbar> {
  double _thumbHeight = 410.0;
  double _thumbTopMargin = 0.0;

  @override
  void initState() {
    super.initState();
    // Listen to scroll events to update the thumb's position and size.
    widget.scrollController.addListener(_updateThumb);
    // A small delay to ensure scroll metrics are available.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateThumb();
    });
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_updateThumb);
    super.dispose();
  }

  void _updateThumb() {
    if (!mounted || !widget.scrollController.hasClients) {
      return;
    }

    final scrollMetrics = widget.scrollController.position;
    final double maxScroll = scrollMetrics.maxScrollExtent;
    final double viewportDimension = scrollMetrics.viewportDimension;
    final double totalContentHeight = maxScroll + viewportDimension;

    if (totalContentHeight == 0 || viewportDimension >= totalContentHeight) {
      setState(() {
        _thumbHeight = 0; // Hide thumb if no scroll is needed
      });
      return;
    }

    final trackHeight = context.size?.height ?? 0;

    setState(() {
      // Calculate thumb height based on the ratio of visible content.
      _thumbHeight = trackHeight * (viewportDimension / totalContentHeight);

      // Calculate thumb position based on the current scroll offset.
      _thumbTopMargin = (trackHeight - _thumbHeight) * (scrollMetrics.pixels / maxScroll);
    });
  }

  void _onDragUpdate(DragUpdateDetails details) {
    if (!widget.scrollController.hasClients) return;

    final scrollMetrics = widget.scrollController.position;
    final trackHeight = context.size!.height;

    // Convert drag delta on the track to scroll delta on the content.
    double scrollDelta = details.delta.dy * (scrollMetrics.maxScrollExtent / (trackHeight - _thumbHeight));

    // Jump to the new scroll position.
    widget.scrollController.jumpTo(
      (scrollMetrics.pixels + scrollDelta).clamp(0.0, scrollMetrics.maxScrollExtent),
    );
  }

  @override
  Widget build(BuildContext context) {
    print("thumb height $_thumbHeight");
    if (_thumbHeight <= 0) {
      return const SizedBox.shrink(); // Don't show anything if not scrollable
    }

    return GestureDetector(
      onVerticalDragUpdate: _onDragUpdate,
      child: Container(
        width: widget.width,
        height: widget.trackHeight,
        color: widget.trackColor,
        child: Container(
          width: widget.width,
          height: _thumbHeight,
          decoration: BoxDecoration(
            color: widget.thumbColor,
            borderRadius: BorderRadius.all(widget.thumbRadius),
          ),
        ),
      ),
    );
  }
}
