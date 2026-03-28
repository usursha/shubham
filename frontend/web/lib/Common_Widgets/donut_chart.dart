

// class DonutChart extends StatelessWidget {
//   final double blueValue;
//   final double redValue;
//
//   const DonutChart({
//     Key? key,
//     required this.blueValue,
//     required this.redValue,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     Map<String, double> dataMap = {
//       "Blue": blueValue,
//       "Red": redValue,
//     };
//
//     return PieChart(
//       dataMap: dataMap,
//       animationDuration: Duration(milliseconds: 800),
//       chartType: ChartType.ring,
//       ringStrokeWidth: 18,
//       baseChartColor: Colors.transparent,
//       chartLegendSpacing: 4,
//       chartValuesOptions: ChartValuesOptions(showChartValues: false),
//       colorList: [
//         Color(0xFF3D51B4), // Blue from the image
//         Color(0xFFE53935), // Red from the image
//       ],
//       totalValue: blueValue + redValue,
//     );
//   }
// }




// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class CustomDonutChart extends StatelessWidget {
//   final double blueValue;
//   final double redValue;
//
//
//
//
//   const CustomDonutChart({
//     Key? key,
//     required this.blueValue,
//     required this.redValue,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     double total = blueValue + redValue;
//     Map<String, double> dataMap = {
//       "Blue": blueValue,
//       "Red": redValue,
//     };
//
//     return SizedBox(
//       width: 120,
//       height: 120,
//       child: PieChart(
//         PieChartData(
//           sectionsSpace: 4, // <-- gap between sections
//           centerSpaceRadius: 35,
//           startDegreeOffset: -90,
//           borderData: FlBorderData(border: Border(top: BorderSide())),
//           sections: [
//             PieChartSectionData(
//               color: Color(0xFFE53935), // Red
//               value: redValue,
//               showTitle: false,
//               radius: 20,
//
//             ),
//             PieChartSectionData(
//               color: Color(0xFF3D51B4), // Blue
//               value: blueValue,
//               showTitle: false,
//               radius: 20,
//
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//

// import 'dart:math';
// import 'package:flutter/material.dart';
//
// class CustomDonutChart extends StatelessWidget {
//   final double redValue;
//   final double blueValue;
//   final double strokeWidth;
//   final double size;
//
//   const CustomDonutChart({
//     Key? key,
//     required this.redValue,
//     required this.blueValue,
//     this.strokeWidth = 20,
//     this.size = 100,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: size,
//       height: size,
//       child: CustomPaint(
//         painter: _DonutPainter(
//           redValue: redValue,
//           blueValue: blueValue,
//           strokeWidth: strokeWidth,
//           gapDegrees: 4, // 👈 gap between segments
//         ),
//       ),
//     );
//   }
// }
//
//
// class _DonutPainter extends CustomPainter {
//   final double redValue;
//   final double blueValue;
//   final double strokeWidth;
//   final double gapDegrees;
//
//   _DonutPainter({
//     required this.redValue,
//     required this.blueValue,
//     required this.strokeWidth,
//     required this.gapDegrees,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final total = redValue + blueValue;
//     final center = Offset(size.width / 2, size.height / 2);
//     final radius = (size.width - strokeWidth) / 2;
//
//     final redSweep = (redValue / total) * (360 - 2 * gapDegrees);
//     final blueSweep = (blueValue / total) * (360 - 2 * gapDegrees);
//
//     final redPaint = Paint()
//       ..color = const Color(0xFFE53935)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWidth
//       ..strokeCap = StrokeCap.butt;
//
//     final bluePaint = Paint()
//       ..color = const Color(0xFF3D51B4)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWidth
//       ..strokeCap = StrokeCap.butt;
//
//     final arcRect = Rect.fromCircle(center: center, radius: radius);
//
//     // 🔴 Red arc
//     final redStartAngle = _degreesToRadians(-90 + gapDegrees / 2);
//     canvas.drawArc(arcRect, redStartAngle, _degreesToRadians(redSweep), false, redPaint);
//
//     // 🔵 Blue arc
//     final blueStartAngle = redStartAngle + _degreesToRadians(redSweep + gapDegrees);
//     canvas.drawArc(arcRect, blueStartAngle, _degreesToRadians(blueSweep), false, bluePaint);
//
//     // 🟠 Rounded tips (radius = 2)
//     final tipRadius = 2.0;
//     final tipPaintRed = Paint()..color = const Color(0xFFE53935);
//     final tipPaintBlue = Paint()..color = const Color(0xFF3D51B4);
//
//     // Red arc tips
//     final redStart = _pointOnCircle(center, radius, redStartAngle);
//     final redEnd = _pointOnCircle(center, radius, redStartAngle + _degreesToRadians(redSweep));
//     canvas.drawCircle(redStart, tipRadius, tipPaintRed);
//     canvas.drawCircle(redEnd, tipRadius, tipPaintRed);
//
//     // Blue arc tips
//     final blueStart = _pointOnCircle(center, radius, blueStartAngle);
//     final blueEnd = _pointOnCircle(center, radius, blueStartAngle + _degreesToRadians(blueSweep));
//     canvas.drawCircle(blueStart, tipRadius, tipPaintBlue);
//     canvas.drawCircle(blueEnd, tipRadius, tipPaintBlue);
//   }
//
//   Offset _pointOnCircle(Offset center, double radius, double angle) {
//     return Offset(
//       center.dx + radius * cos(angle),
//       center.dy + radius * sin(angle),
//     );
//   }
//
//   double _degreesToRadians(double degrees) => degrees * pi / 180;
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }


//
// class _DonutPainter extends CustomPainter {
//   final double redValue;
//   final double blueValue;
//   final double strokeWidth;
//   final double gapDegrees;
//
//   _DonutPainter({
//     required this.redValue,
//     required this.blueValue,
//     required this.strokeWidth,
//     required this.gapDegrees,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final total = redValue + blueValue;
//     final center = Offset(size.width / 2, size.height / 2);
//     final radius = (size.width - strokeWidth) / 2.5;
//
//     final redSweep = (redValue / total) * (360 - 2 * gapDegrees);
//     final blueSweep = (blueValue / total) * (360 - 2 * gapDegrees);
//
//     final redPaint = Paint()
//       ..color = const Color(0xFFE53935)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWidth
//       ..strokeCap = StrokeCap.round;
//
//     final bluePaint = Paint()
//       ..color = const Color(0xFF3D51B4)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWidth
//       ..strokeCap = StrokeCap.round;
//
//     // 🔴 Red arc: offset start by half gap
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       _degreesToRadians(-90 + gapDegrees / 2),
//       _degreesToRadians(redSweep),
//       false,
//       redPaint,
//     );
//
//     // 🔵 Blue arc: offset start by red arc + full gap + half gap
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       _degreesToRadians(-90 + gapDegrees / 2 + redSweep + gapDegrees),
//       _degreesToRadians(blueSweep),
//       false,
//       bluePaint,
//     );
//   }
//
//   double _degreesToRadians(double degrees) => degrees * pi / 180;
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }



import 'dart:math';
import 'package:flutter/material.dart';

class CustomDonutChart extends StatelessWidget {
  final double redValue;
  final double blueValue;
  final double strokeWidth;
  final double size;

  const CustomDonutChart({
    Key? key,
    required this.redValue,
    required this.blueValue,
    this.strokeWidth = 20,
    this.size = 60,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _DonutPainter(
          redValue: redValue,
          blueValue: blueValue,
          strokeWidth: strokeWidth,
          gapDegrees: 9,
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double redValue;
  final double blueValue;
  final double strokeWidth;
  final double gapDegrees;

  _DonutPainter({
    required this.redValue,
    required this.blueValue,
    required this.strokeWidth,
    required this.gapDegrees,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final total = redValue + blueValue;
    if (total == 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2-80;
    final arcRect = Rect.fromCircle(center: center, radius: radius);

    final redSweep = (redValue / total) * (360 - 2 * gapDegrees);
    final blueSweep = (blueValue / total) * (360 - 2 * gapDegrees);

    final redPaint = Paint()
      ..color = const Color(0xFFE53935)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    final bluePaint = Paint()
      ..color = const Color(0xFF3D51B4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    // 🔴 Red arc
    final redStartAngle = _degreesToRadians(-90 + gapDegrees / 2);
    final redEndAngle = redStartAngle + _degreesToRadians(redSweep);
    canvas.drawArc(arcRect, redStartAngle, _degreesToRadians(redSweep), false, redPaint);

    // 🔵 Blue arc
    final blueStartAngle = redEndAngle + _degreesToRadians(gapDegrees);
    final blueEndAngle = blueStartAngle + _degreesToRadians(blueSweep);
    canvas.drawArc(arcRect, blueStartAngle, _degreesToRadians(blueSweep), false, bluePaint);

    // 🎯 Manually draw rounded tips with radius = 2
    const tipRadius = 10.0;
    final redTipPaint = Paint()..color = const Color(0xFFE53935);
    final blueTipPaint = Paint()..color = const Color(0xFF3D51B4);

    // Red tips
    final redStart = _pointOnCircle(center, radius, redStartAngle);
    final redEnd = _pointOnCircle(center, radius, redEndAngle);
    canvas.drawCircle(redStart, tipRadius, redTipPaint);
    canvas.drawCircle(redEnd, tipRadius, redTipPaint);

    // Blue tips
    final blueStart = _pointOnCircle(center, radius, blueStartAngle);
    final blueEnd = _pointOnCircle(center, radius, blueEndAngle);
    canvas.drawCircle(blueStart, tipRadius, blueTipPaint);
    canvas.drawCircle(blueEnd, tipRadius, blueTipPaint);
  }

  Offset _pointOnCircle(Offset center, double radius, double angle) {
    return Offset(
      center.dx + radius * cos(angle),
      center.dy + radius * sin(angle),
    );
  }

  double _degreesToRadians(double degrees) => degrees * pi / 180;

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}




