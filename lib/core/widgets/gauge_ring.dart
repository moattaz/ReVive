import 'dart:math' as math;
import 'package:flutter/material.dart';

class RingSpec {
  final double radius;
  final double progress; // 0..1
  final Color color;
  final Color track;
  const RingSpec(this.radius, this.progress, this.color, this.track);
}

class RingsPainter extends CustomPainter {
  final List<RingSpec> rings;
  final double stroke;
  const RingsPainter(this.rings, this.stroke);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    for (final r in rings) {
      final track = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = r.track;
      canvas.drawCircle(center, r.radius, track);
      final arc = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = r.color;
      canvas.drawArc(Rect.fromCircle(center: center, radius: r.radius), -math.pi / 2,
          2 * math.pi * r.progress.clamp(0.0, 1.0), false, arc);
    }
  }

  @override
  bool shouldRepaint(covariant RingsPainter old) => old.rings != rings || old.stroke != stroke;
}

class GaugeRing extends StatelessWidget {
  final double progress;
  final Color color;
  final Color track;
  final double size;
  final double stroke;
  final Widget? child;

  const GaugeRing({
    super.key,
    required this.progress,
    required this.color,
    required this.track,
    this.size = 144,
    this.stroke = 12,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: RingsPainter([RingSpec((size - stroke) / 2, progress, color, track)], stroke),
          ),
          if (child != null) child!,
        ],
      ),
    );
  }
}