import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../domain/entities/progress_summary.dart';

class TrendChart extends StatefulWidget {
  final List<TrendPoint> points;
  final int initialSelected;
  const TrendChart({super.key, required this.points, required this.initialSelected});

  @override
  State<TrendChart> createState() => _TrendChartState();
}

class _TrendChartState extends State<TrendChart> {
  late int _sel = widget.initialSelected;

  // Axis (derived from the Figma geometry)
  static const double yMin = 32, yMax = 73, targetMax = 45;
  static const levels = [
    (73.0, 'Stage 3 Severe'),
    (60.0, 'Stage 2 Fatigue'),
    (45.0, 'Stage 1 Strain'),
    (32.0, 'Stage 0 Baseline'),
  ];
  static const double chartH = 250;

  void _select(double dx, double w) {
    final i = (dx / (w / widget.points.length)).floor().clamp(0, widget.points.length - 1);
    if (i != _sel) setState(() => _sel = i);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final pts = widget.points;

    return LayoutBuilder(builder: (_, cs) {
      final w = cs.maxWidth;
      final cell = w / pts.length;
      final selX = (_sel + 0.5) * cell;
      final p = pts[_sel];
      final tipLeft = (selX - 65).clamp(0.0, w - 140.0);

      return Column(
        children: [
          SizedBox(
            height: chartH,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (d) => _select(d.localPosition.dx, w),
              onHorizontalDragUpdate: (d) => _select(d.localPosition.dx, w),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _ChartPainter(
                        values: pts.map((e) => e.value).toList(),
                        selected: _sel,
                        line: c.link,
                        grid: dark ? c.border : const Color(0xFFEFEEEA),
                        labelColor: c.hint,
                        zone: dark ? const Color(0x14FDF1CC) : const Color(0x59EEE2BE),
                        zoneLabel: dark ? c.textSoft : const Color(0xFF4E472C),
                        dotFill: dark ? c.surface : Colors.white,
                        selectedDot: dark ? const Color(0xFFFDF1CC) : c.primary,
                      ),
                    ),
                  ),
                  Positioned(
                    left: tipLeft,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: dark ? c.chipBg : c.primary,
                        borderRadius: BorderRadius.circular(8),
                        border: dark ? Border.all(color: const Color(0x66FDF1CC)) : null,
                        boxShadow: const [
                          BoxShadow(color: Color(0x1A000000), offset: Offset(0, 4), blurRadius: 6, spreadRadius: -1),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('${p.day} • Index: ${p.value.round()}',
                              style: AppText.body(11, const Color(0xFFDEE0FF), w: FontWeight.w600, h: 14 / 11)),
                          if (p.note != null)
                            Text(p.note!,
                                style: AppText.body(10, const Color(0xFFC7C5D0), h: 12.5 / 10)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < pts.length; i++)
                Expanded(
                  child: Text(
                    pts[i].day,
                    textAlign: TextAlign.center,
                    style: AppText.body(11, i == _sel ? c.textPrimary : c.hint,
                        w: i == _sel ? FontWeight.w600 : FontWeight.w500, ls: 0.33, h: 14 / 11),
                  ),
                ),
            ],
          ),
        ],
      );
    });
  }
}

class _ChartPainter extends CustomPainter {
  final List<double> values;
  final int selected;
  final Color line, grid, labelColor, zone, zoneLabel, dotFill, selectedDot;

  _ChartPainter({
    required this.values,
    required this.selected,
    required this.line,
    required this.grid,
    required this.labelColor,
    required this.zone,
    required this.zoneLabel,
    required this.dotFill,
    required this.selectedDot,
  });

  double _y(double v, Size s) {
    final top = s.height * 0.111, bottom = s.height * 0.889;
    final t = (v - _TrendChartState.yMin) / (_TrendChartState.yMax - _TrendChartState.yMin);
    return bottom - t * (bottom - top);
  }

  void _text(Canvas canvas, String t, Offset o, Color color, {bool right = false, double maxW = 200}) {
    final tp = TextPainter(
      text: TextSpan(text: t, style: AppText.body(12.4, color)),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxW);
    canvas.drawText(tp, right ? Offset(o.dx - tp.width, o.dy) : o);
  }

  @override
  void paint(Canvas canvas, Size s) {
    final cell = s.width / values.length;
    Offset pt(int i) => Offset((i + 0.5) * cell, _y(values[i], s));

    // Target equilibrium zone
    final zoneTop = _y(_TrendChartState.targetMax, s);
    final zoneBottom = _y(_TrendChartState.yMin, s);
    canvas.drawRect(Rect.fromLTRB(0, zoneTop, s.width, zoneBottom), Paint()..color = zone);
    _text(canvas, 'Target Equilibrium (≤45)',
        Offset(s.width - 8, zoneTop + (zoneBottom - zoneTop) / 2 - 2), zoneLabel, right: true);

    // Grid + stage labels
    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1.1;
    for (final l in _TrendChartState.levels) {
      final y = _y(l.$1, s);
      canvas.drawLine(Offset(0, y), Offset(s.width, y), gridPaint);
      _text(canvas, l.$2, Offset(4, y - 18), labelColor);
    }

    // Area
    final path = Path()..moveTo(pt(0).dx, pt(0).dy);
    for (var i = 1; i < values.length; i++) {
      final a = pt(i - 1), b = pt(i);
      final dx = (b.dx - a.dx) / 2;
      path.cubicTo(a.dx + dx, a.dy, b.dx - dx, b.dy, b.dx, b.dy);
    }
    final area = Path.from(path)
      ..lineTo(pt(values.length - 1).dx, zoneBottom)
      ..lineTo(pt(0).dx, zoneBottom)
      ..close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [line.withValues(alpha: 0.28), line.withValues(alpha: 0.02)],
        ).createShader(Rect.fromLTRB(0, 0, s.width, zoneBottom)),
    );

    // Selected guide
    final sp = pt(selected);
    final dash = Paint()
      ..color = labelColor
      ..strokeWidth = 1;
    for (double y = sp.dy; y < zoneBottom; y += 6) {
      canvas.drawLine(Offset(sp.dx, y), Offset(sp.dx, (y + 3).clamp(0, zoneBottom)), dash);
    }

    // Line
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );

    // Dots
    for (var i = 0; i < values.length; i++) {
      final p = pt(i);
      final isSel = i == selected;
      canvas.drawCircle(p, isSel ? 5.5 : 4, Paint()..color = isSel ? selectedDot : dotFill);
      canvas.drawCircle(
        p,
        isSel ? 5.5 : 4,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = isSel ? dotFill : line,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ChartPainter old) =>
      old.selected != selected || old.values != values || old.line != line;
}

extension on Canvas {
  void drawText(TextPainter tp, Offset o) => tp.paint(this, o);
}