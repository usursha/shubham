// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:flutter/scheduler.dart';
//
//
//
// class ClockRingGlow extends StatefulWidget {
//   const ClockRingGlow({super.key});
//
//   @override
//   State<ClockRingGlow> createState() => _ClockRingGlowState();
// }
//
// class _ClockRingGlowState extends State<ClockRingGlow> with TickerProviderStateMixin {
//   late final Ticker _ticker;
//   late DateTime _now;
//
//   @override
//   void initState() {
//     super.initState();
//     _now = DateTime.now();
//     _ticker = createTicker((_) {
//       setState(() => _now = DateTime.now());
//     })..start();
//   }
//
//   @override
//   void dispose() {
//     _ticker.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final seconds = _now.second + _now.millisecond / 1000;
//     final angle = -2 * pi * (seconds / 60); // clockwise
//
//     return SizedBox(
//       width: 150,
//       height: 150,
//       child: CustomPaint(
//         painter: RingGlowPainter(angle),
//       ),
//     );
//   }
// }
//
// class RingGlowPainter extends CustomPainter {
//   final double arrowAngle; // in radians
//
//   RingGlowPainter(this.arrowAngle);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = size.center(Offset.zero);
//     final radius = size.width / 2;
//
//     /// === Gradient Glow Ring ===
//     final glowStart = arrowAngle - pi / 24; // trail before arrow
//     final glowEnd = glowStart + 2 * pi;
//
//     final ringPaint = Paint()
//       ..shader = SweepGradient(
//         startAngle: glowStart,
//         endAngle: glowEnd,
//         stops: const [
//           0.0,     // start soft white
//           0.04,    // begin fading in pale blue
//           0.06,    // bright indigo (peak)
//           0.08,    // fading out pale blue
//           0.12,    // back to soft white
//           1.0      // rest soft white
//         ],
//         colors: const [
//           Color(0xFFF5F7FB),   // soft white
//           Color(0xFFE1E6FA),   // pale blue fade-in
//           Color(0xFF6F7DFB),   // peak glow at arrow
//           Color(0xFFE1E6FA),   // pale blue fade-out
//           Color(0xFFF5F7FB),   // soft white
//           Color(0xFFF5F7FB),   // full circle
//         ],
//       ).createShader(Rect.fromCircle(center: center, radius: radius))
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 14
//       ..strokeCap = StrokeCap.round;
//
//     canvas.drawCircle(center, radius - 6, ringPaint);
//
//     /// === Second Hand (Arrow)
//     final handLength = radius - 10;
//     final handEnd = Offset(
//       center.dx + handLength * cos(arrowAngle),
//       center.dy + handLength * sin(arrowAngle),
//     );
//
//     final handPaint = Paint()
//       ..color = Colors.white
//       ..strokeWidth = 3.5
//       ..strokeCap = StrokeCap.round;
//
//     canvas.drawLine(center, handEnd, handPaint);
//
//     /// === Center Dot
//     final centerGlow = Paint()
//       ..shader = RadialGradient(
//         colors: [
//           const Color(0xFF6F7DFB),
//           const Color(0xFF6F7DFB).withOpacity(0.2),
//         ],
//       ).createShader(Rect.fromCircle(center: center, radius: 10));
//     canvas.drawCircle(center, 6, centerGlow);
//
//     /// === Tip Circle
//     const tipRadius = 10.0;
//     final tipFill = Paint()..color = Colors.white;
//     final tipBorder = Paint()
//       ..color = const Color(0xFF6F7DFB)
//       ..strokeWidth = 2
//       ..style = PaintingStyle.stroke;
//
//     canvas.drawCircle(handEnd, tipRadius, tipFill);
//     canvas.drawCircle(handEnd, tipRadius, tipBorder);
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }



import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class RealtimeClock extends StatefulWidget {
  @override
  _RealtimeClockState createState() => _RealtimeClockState();
}

class _RealtimeClockState extends State<RealtimeClock> {
  Timer? _timer;
  DateTime _currentTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        width: 200,
        height: 200,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Clock face with gradient
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFF5F5F5), Color(0xFFA1B5E5)],
                ),
              ),
            ),
            // Center circle
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF4A90E2),
              ),
            ),
            // Glow effect
            CustomPaint(
              painter: GlowPainter(_currentTime.second),
            ),
            // Seconds needle
            CustomPaint(
              painter: SecondsNeedlePainter(_currentTime.second),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondsNeedlePainter extends CustomPainter {
  final int second;

  SecondsNeedlePainter(this.second);

  @override
  void paint(Canvas canvas, Size size) {
    double radius = size.width / 2;
    double angle = - (second / 60.0) * 2 * pi; // Counterclockwise angle

    // Calculate the end point of the needle
    double x = radius + radius * sin(angle);
    double y = radius - radius * cos(angle);

    // Draw the needle
    Paint needlePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(radius, radius), Offset(x, y), needlePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class GlowPainter extends CustomPainter {
  final int second;

  GlowPainter(this.second);

  @override
  void paint(Canvas canvas, Size size) {
    double radius = size.width / 2;
    double angle = - (second / 60.0) * 2 * pi; // Counterclockwise angle

    // Calculate the position of the glow (same as needle tip)
    double x = radius + radius * sin(angle);
    double y = radius - radius * cos(angle);

    // Define the glow radius
    double glowRadius = 15;

    // Create a radial gradient for the glow effect
    final gradient = RadialGradient(
      colors: [
        Color(0xFF4A90E2).withOpacity(0.8),
        Color(0xFF4A90E2).withOpacity(0.2),
        Colors.transparent,
      ],
      stops: [0.0, 0.5, 1.0],
    ).createShader(Rect.fromCircle(center: Offset(x, y), radius: glowRadius));

    // Draw the glow
    Paint glowPaint = Paint()..shader = gradient;
    canvas.drawCircle(Offset(x, y), glowRadius, glowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
