import 'dart:html' as html;
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class SaveCircleWeb extends StatefulWidget {
  @override
  _SaveCircleWebState createState() => _SaveCircleWebState();
}

class _SaveCircleWebState extends State<SaveCircleWeb> {
  final GlobalKey _repaintKey = GlobalKey();

  Future<void> _saveCircle() async {
    RenderRepaintBoundary boundary =
        _repaintKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

    ui.Image image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final Uint8List pngBytes = byteData!.buffer.asUint8List();

    // 🔥 Clip into circle
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paint = Paint();

    final size = Size(image.width.toDouble(), image.height.toDouble());
    final radius = size.shortestSide / 3;
    final center = Offset(size.width / 2, size.height / 2);

    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
    );
    canvas.drawImage(image, Offset.zero, paint);

    final picture = recorder.endRecording();
    final circleImage =
        await picture.toImage(image.width, image.height);

    final circleData =
        await circleImage.toByteData(format: ui.ImageByteFormat.png);
    final Uint8List circleBytes = circleData!.buffer.asUint8List();

    // ✅ Create download link for web
    final blob = html.Blob([circleBytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", "circle.png")
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _saveCircle,
        child: Icon(Icons.download),
      ),
      body: Center(
        child: RepaintBoundary(
          key: _repaintKey,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.network(
                'https://picsum.photos/400/400',
                width: 300,
                height: 300,
                fit: BoxFit.cover,
              ),
              CustomPaint(
                size: Size(300, 300),
                painter: HolePainter(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HolePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(Offset.zero & size, Paint());
    final overlayPaint = Paint()..color = Colors.black.withOpacity(0.6);
    canvas.drawRect(Offset.zero & size, overlayPaint);

    final holePaint = Paint()..blendMode = BlendMode.clear;
    canvas.drawCircle(size.center(Offset.zero), 80, holePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
