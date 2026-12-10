class TextSegment {
  final String text;
  final bool bold;
  const TextSegment(this.text, {this.bold = false});
}

class TrendPoint {
  final String day;
  final double value;
  final String? note;
  const TrendPoint(this.day, this.value, {this.note});
}

class WeekBar {
  final String letter;
  final double studyShare; // 0..1 of the stacked bar
  const WeekBar(this.letter, this.studyShare);
}

class Milestone {
  final String time;
  final String title;
  final String subtitle;
  final bool gold;
  const Milestone(this.time, this.title, this.subtitle, {this.gold = false});
}

class ProgressSummary {
  final int index;
  final String stageLabel;
  final String deltaLabel;
  final List<TrendPoint> trend;
  final int selectedDay;

  final String avgStudy;
  final String avgSleep;
  final String ratio;
  final List<WeekBar> bars;
  final int highlightBar;
  final List<TextSegment> balanceInsight;

  final int adherencePercent;
  final List<TextSegment> adherenceText;
  final String microHabit;

  final List<Milestone> milestones;

  const ProgressSummary({
    required this.index,
    required this.stageLabel,
    required this.deltaLabel,
    required this.trend,
    required this.selectedDay,
    required this.avgStudy,
    required this.avgSleep,
    required this.ratio,
    required this.bars,
    required this.highlightBar,
    required this.balanceInsight,
    required this.adherencePercent,
    required this.adherenceText,
    required this.microHabit,
    required this.milestones,
  });
}