import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';

class TransactionProgressBar extends StatefulWidget {
  final int value; // 0 to 120
  final String label;
  final double barHeight;
  final double barWidth;
  final bool? isCrossIcon;

  const TransactionProgressBar({
    super.key,
    required this.value,
    this.barHeight = 16,
    this.barWidth = 290,
    this.isCrossIcon = false,
    this.label = "Transactions"
  });

  @override
  State<TransactionProgressBar> createState() => _TransactionProgressBarState();
}

class _TransactionProgressBarState extends State<TransactionProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  static const int maxValue = 120;
  static const Color barColor = Color(0xFFE48927);
  static const Color bgColor = Color(0xFFF3F3F3);

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _animation = Tween<double>(
      begin: 0,
      end: widget.value.clamp(0, maxValue).toDouble(),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut))
      ..addListener(() => setState(() {}));
    _controller.forward();
  }

  @override
  void didUpdateWidget(TransactionProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    _animation = Tween<double>(
      begin: _animation.value,
      end: widget.value.clamp(0, maxValue).toDouble(),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller
      ..reset()
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double progress = (_animation.value / maxValue).clamp(0.0, 1.0);
    final double currentLeft = progress * widget.barWidth;
    final double hundredMarkLeft = (100 / maxValue) * widget.barWidth;
    Color barColor = widget.value > 100 ? Color(0xFFE48927) : ColorWrapper.onLayerSuccess;

    return SizedBox(
      width: widget.barWidth + 32,
      child: LayoutBuilder(
        builder: (context,constraints) {
          final usableTrackWidth = constraints.maxWidth;
          final valueXOffset = (widget.value / 120) * usableTrackWidth
              - offsetPadding(sliderValue: widget.value.toDouble());
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Arrow + Value (Stacked over progress)
              SizedBox(
                height: 36,
                child: Stack(
                  children: [
                    Positioned(
                      left: valueXOffset,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(right: (widget.value >= 112 ) ? 20 : 0,
                                left: widget.value < 5 ? 10 : 0
                            ),
                            child: Text(
                              '${widget.value}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: barColor,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.zero,
                            child: Icon(Icons.arrow_drop_down,
                                size: 20, color: barColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Progress bar with overlay
              Stack(
                children: [
                  // Background bar
                  Container(
                    width: widget.barWidth,
                    height: widget.barHeight,
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  // Foreground progress bar
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    width: progress * widget.barWidth,
                    height: widget.barHeight,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  // Vertical line at 100
                  Positioned(
                    left: hundredMarkLeft,
                    top: -4,
                    bottom: -4,
                    child: Container(
                      width: 1,
                      height: widget.barHeight + 18,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              Transform.translate(offset: Offset(widget.barWidth < 299 ? 234 : 398,widget.barWidth < 299 ? 6 : 0),
              child:
                Text(
                  '100', style: TextStyleWrapper.textStyle400(fontSize: !widget.isCrossIcon! ? 10 : 16, color: ColorWrapper.onLayerTertiary),
                ),
              ),

              Transform.translate(
                offset: Offset(0, widget.barWidth < 299 ? -9 : -24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('0', style: TextStyleWrapper.textStyle400(fontSize: !widget.isCrossIcon! ? 10 : 16, color: ColorWrapper.onLayerTertiary)),
                    if(!widget.isCrossIcon!)
                    Text(widget.label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                    const Icon(Icons.star_border, size: 14, color:  Color(0xFFE48927)),
                  ],
                ),
              ),
              if(widget.isCrossIcon!)
              Center(child: Text(widget.label,style: TextStyleWrapper.textStyle600(fontSize: 16,color: ColorWrapper.onLayerTertiary)))
            ],
          );
        }
      ),
    );
  }
  double offsetPadding({required double sliderValue}){
    if(sliderValue > 110 && sliderValue <= 111){
      return 4;
    }
    if(sliderValue >= 112  && sliderValue <= 114){
      return 10;
    }
    if(sliderValue >= 115){
      return 24;
    }
    return 2;
  }
}
