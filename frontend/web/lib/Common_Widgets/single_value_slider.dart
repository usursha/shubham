import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ops360/app/core/common/responsive_text_sizer.dart';

// class SingleValueSlider extends StatefulWidget {
//   final double width;
//   const SingleValueSlider({super.key,required this.width});
//
//   @override
//   State<SingleValueSlider> createState() => _SingleValueSliderState();
// }
//
// class _SingleValueSliderState extends State<SingleValueSlider> {
//   double _sliderValue = 50; // Initial value
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: widget.width,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//         Stack(
//         children: [
//         // Label ABOVE the track line
//         Positioned(
//         left: (_sliderValue / 100) * (widget.width-32),
//         top: 0, // Top of the stack
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               _sliderValue.round().toString(),
//               style: TextStyleWrapper.textStyle600(fontSize: context.responsiveFontSize(14.0),color: ColorWrapper.onLayerSuccess),
//             ),
//             const Icon(Icons.arrow_drop_down, color: ColorWrapper.onLayerSuccess, size: 24,fill: 0.1,),
//           ],
//         ),
//       ),
//
//       // Slider BELOW the label
//       Padding(
//         padding: const EdgeInsets.only(top: 28.0),
//         child: SliderTheme(
//           data: SliderTheme.of(context).copyWith(
//             activeTrackColor: ColorWrapper.onLayerSuccess,
//             inactiveTrackColor: Colors.grey.shade300,
//             thumbColor: ColorWrapper.onLayerSuccess,
//             overlayColor: ColorWrapper.onLayerSuccess.withOpacity(0.2),
//             trackHeight: 16.0,
//             trackShape: const RoundedEndSliderTrack(),
//             thumbShape: HiddenThumbComponentShape(),
//           ),
//           child: Slider(
//             min: 0,
//             max: 100,
//             value: _sliderValue,
//             onChanged: (value) {
//               setState(() {
//                 _sliderValue = value;
//               });
//             },
//           ),
//         ),
//       ),
//       ],
//     ),
//
//              Padding(
//                padding: const EdgeInsets.symmetric(horizontal: 16),
//                child: Row(
//                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                  children: [
//                    Text("0", style: TextStyleWrapper.textStyle400(fontSize: context.responsiveFontSize(11.0),color: ColorWrapper.onLayerTertiary)),
//                    Text("100", style: TextStyleWrapper.textStyle400(fontSize: context.responsiveFontSize(11.0),color: ColorWrapper.onLayerTertiary)),
//                  ],
//                ),
//              )
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
//
//
// class RoundedEndSliderTrack extends SliderTrackShape {
//   const RoundedEndSliderTrack();
//
//   @override
//   Rect getPreferredRect({
//     required RenderBox parentBox,
//     Offset offset = Offset.zero,
//     required SliderThemeData sliderTheme,
//     bool isEnabled = false,
//     bool isDiscrete = false,
//   }) {
//     final trackHeight = sliderTheme.trackHeight ?? 4.0;
//     final trackLeft = offset.dx + 16;
//     final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
//     final trackWidth = parentBox.size.width - 32;
//     return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
//   }
//
//   @override
//   void paint(
//       PaintingContext context,
//       Offset offset, {
//         required RenderBox parentBox,
//         required SliderThemeData sliderTheme,
//         required Animation<double> enableAnimation,
//         required TextDirection textDirection,
//         required Offset thumbCenter,
//         Offset? secondaryOffset, // ✅ Add this line
//         bool isEnabled = false,
//         bool isDiscrete = false,
//       }) {
//     final trackRect = getPreferredRect(
//       parentBox: parentBox,
//       offset: offset,
//       sliderTheme: sliderTheme,
//       isEnabled: isEnabled,
//       isDiscrete: isDiscrete,
//     );
//
//     final activePaint = Paint()..color = sliderTheme.activeTrackColor ?? ColorWrapper.onLayerSuccess;
//     final inactivePaint = Paint()..color = sliderTheme.inactiveTrackColor ?? Colors.grey;
//
//     const radius = Radius.circular(4.0);
//     final activeTrack = RRect.fromLTRBAndCorners(
//       trackRect.left,
//       trackRect.top,
//       thumbCenter.dx,
//       trackRect.bottom,
//       topLeft: radius,
//       bottomLeft: radius,
//     );
//     final inactiveTrack = RRect.fromLTRBAndCorners(
//       thumbCenter.dx,
//       trackRect.top,
//       trackRect.right,
//       trackRect.bottom,
//       topRight: radius,
//       bottomRight: radius,
//     );
//
//     context.canvas.drawRRect(activeTrack, activePaint);
//     context.canvas.drawRRect(inactiveTrack, inactivePaint);
//   }
// }
//
//
// class HiddenThumbComponentShape extends SliderComponentShape {
//   const HiddenThumbComponentShape();
//
//   @override
//   Size getPreferredSize(bool isEnabled, bool isDiscrete) => Size.zero;
//
//   @override
//   void paint(
//       PaintingContext context,
//       Offset center, {
//         required Animation<double> activationAnimation,
//         required Animation<double> enableAnimation,
//         required bool isDiscrete,
//         required TextPainter labelPainter,
//         required RenderBox parentBox,
//         required SliderThemeData sliderTheme,
//         required TextDirection textDirection,
//         required double value,
//         required double textScaleFactor,
//         required Size sizeWithOverflow,
//       }) {}
// }



import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:ops360/app/core/common/responsive_text_sizer.dart';

class SingleValueSlider extends StatefulWidget {
  final double width;
  final double sliderValue;
   SingleValueSlider({super.key, required this.width,required this.sliderValue});

  @override
  State<SingleValueSlider> createState() => _SingleValueSliderState();
}

class _SingleValueSliderState extends State<SingleValueSlider> {


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final usableTrackWidth = constraints.maxWidth;
          final valueXOffset = (widget.sliderValue / 100) * usableTrackWidth - offsetPadding(sliderValue: widget.sliderValue);

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  Positioned(
                    left: valueXOffset,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(right: (widget.sliderValue > 95 ) ? 20 : 0,
                              left: widget.sliderValue < 5 ? 10 : 0
                          ),
                          child: Text(
                            widget.sliderValue.round().toString(),
                            style: TextStyleWrapper.textStyle600(
                              fontSize: 14.0,
                              color: ColorWrapper.onLayerSuccess,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: (widget.sliderValue > 95 ) ? 5 : 0,
                              left: widget.sliderValue < 5 ? 10 : 0
                          ),
                          child: SvgPicture.asset(
                            "assets/images/down_arrow_grren.svg",
                           // color: ColorWrapper.onLayerSuccess
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: ColorWrapper.onLayerSuccess,
                        inactiveTrackColor: Colors.grey.shade300,
                        thumbColor: ColorWrapper.onLayerSuccess,
                        overlayColor: ColorWrapper.onLayerSuccess.withOpacity(0.2),
                        trackHeight: 16.0,
                        trackShape: const FlushSliderTrack(),
                        thumbShape: const HiddenThumbComponentShape(),
                      ),
                      child: Slider(
                        min: 0,
                        max: 100,
                        value: widget.sliderValue, onChanged: null,
                      ),
                    ),
                  ),
                ],
              ),
              //const SizedBox(height: 6),
              Transform.translate(
                offset: const Offset(0, -16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "0",
                      style: TextStyleWrapper.textStyle400(
                        fontSize: context.responsiveFontSize(11.0),
                        color: ColorWrapper.onLayerTertiary,
                      ),
                    ),
                    Text(
                      "100",
                      style: TextStyleWrapper.textStyle400(
                        fontSize: context.responsiveFontSize(11.0),
                        color: ColorWrapper.onLayerTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  double offsetPadding({required double sliderValue}){
    if(sliderValue >= 98 && sliderValue<=99){
      return 14;
    }
    if(sliderValue > 99 ){
      return 24;
    }
    return 10;
  }
}

class FlushSliderTrack extends SliderTrackShape {
  const FlushSliderTrack();

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 4.0;
    return Rect.fromLTWH(
      offset.dx,
      offset.dy + (parentBox.size.height - trackHeight) / 2,
      parentBox.size.width,
      trackHeight,
    );
  }

  @override
  void paint(
      PaintingContext context,
      Offset offset, {
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required Animation<double> enableAnimation,
        required TextDirection textDirection,
        required Offset thumbCenter,
        bool isEnabled = false,
        bool isDiscrete = false,
        Offset? secondaryOffset,
      }) {
    final rect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    final activePaint = Paint()
      ..color = sliderTheme.activeTrackColor ?? ColorWrapper.onLayerSuccess;
    final inactivePaint = Paint()
      ..color = sliderTheme.inactiveTrackColor ?? Colors.grey;

    const radius = Radius.circular(4.0);

    final activeTrack = RRect.fromLTRBAndCorners(
      rect.left,
      rect.top,
      thumbCenter.dx,
      rect.bottom,
      topLeft: radius,
      bottomLeft: radius,
    );
    final inactiveTrack = RRect.fromLTRBAndCorners(
      thumbCenter.dx,
      rect.top,
      rect.right,
      rect.bottom,
      topRight: radius,
      bottomRight: radius,
    );

    context.canvas.drawRRect(activeTrack, activePaint);
    context.canvas.drawRRect(inactiveTrack, inactivePaint);
  }
}



class RoundedEndSliderTrack extends SliderTrackShape {
  const RoundedEndSliderTrack();

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 4.0;
    final trackLeft = offset.dx + 16;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final trackWidth = parentBox.size.width - 32;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  @override
  void paint(
      PaintingContext context,
      Offset offset, {
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required Animation<double> enableAnimation,
        required TextDirection textDirection,
        required Offset thumbCenter,
        Offset? secondaryOffset,
        bool isEnabled = false,
        bool isDiscrete = false,
      }) {
    final trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    final activePaint = Paint()
      ..color = sliderTheme.activeTrackColor ?? ColorWrapper.onLayerSuccess;
    final inactivePaint = Paint()
      ..color = sliderTheme.inactiveTrackColor ?? Colors.grey;

    const radius = Radius.circular(4.0);
    final activeTrack = RRect.fromLTRBAndCorners(
      trackRect.left,
      trackRect.top,
      thumbCenter.dx,
      trackRect.bottom,
      topLeft: radius,
      bottomLeft: radius,
    );
    final inactiveTrack = RRect.fromLTRBAndCorners(
      thumbCenter.dx,
      trackRect.top,
      trackRect.right,
      trackRect.bottom,
      topRight: radius,
      bottomRight: radius,
    );

    context.canvas.drawRRect(activeTrack, activePaint);
    context.canvas.drawRRect(inactiveTrack, inactivePaint);
  }
}

class HiddenThumbComponentShape extends SliderComponentShape {
  const HiddenThumbComponentShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => Size.zero;

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        required bool isDiscrete,
        required TextPainter labelPainter,
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required double value,
        required double textScaleFactor,
        required Size sizeWithOverflow,
      }) {
    // Hides the thumb
  }
}
