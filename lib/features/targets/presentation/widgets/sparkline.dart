import 'package:flutter/material.dart';

class Sparkline extends StatelessWidget {
  final List<double> points;
  final Color line;
  final Color target;
  const Sparkline({super.key, required this.points, required this.line, required this.target});

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.infinite, painter: _SparkPainter(points, line, target));
}

class _SparkPainter extends CustomPainter {
  final List<double> pts;
  final Color line, target;
  _SparkPainter(this.pts, this.line, this.target);

  @override
  void paint(Canvas canvas, Size s) {
    if (pts.length < 2) return;
    // dashed target line
    final dash = Paint()
      ..color = target
      ..strokeWidth = 1.2;
    final ty = s.height * 0.15;
    for (double x = 0; x < s.width; x += 6) {
      canvas.drawLine(Offset(x, ty), Offset((x + 3).clamp(0, s.width), ty), dash);
    }
    final dx = s.width / (pts.length - 1);
    Offset at(int i) => Offset(i * dx, s.height - pts[i] * s.height * 0.85 - 2);
    final path = Path()..moveTo(at(0).dx, at(0).dy);
    for (var i = 1; i < pts.length; i++) {
      path.lineTo(at(i).dx, at(i).dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeJoin = StrokeJoin.round,
    );
    final dot = Paint()..color = line;
    for (var i = 0; i < pts.length; i++) {
      canvas.drawCircle(at(i), 2.4, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _SparkPainter old) => old.pts != pts;
}