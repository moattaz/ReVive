import 'package:flutter/material.dart';
import 'gauge_ring.dart';

class ConcentricRings extends StatelessWidget {
  final List<double> progress; // outer → inner (3 values)
  final List<Color> colors;    // outer → inner
  final Color track;
  final Widget? center;

  const ConcentricRings({
    super.key,
    required this.progress,
    required this.colors,
    required this.track,
    this.center,
  });

  static const _radii = [66.0, 50.0, 34.0];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(160, 160),
            painter: RingsPainter(
              List.generate(3, (i) => RingSpec(_radii[i], progress[i], colors[i], track)),
              9,
            ),
          ),
          if (center != null) center!,
        ],
      ),
    );
  }
}