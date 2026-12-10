enum GuidelineCategory { sleep, pacing, rest }
enum GuidelineTone { gold, blue, grey }
enum GuidelineFilter { all, sleep, pacing, rest }

class Guideline {
  final String id;
  final GuidelineCategory category;
  final GuidelineTone tone;
  final String tag;
  final String title;
  final String description;
  final List<String> meta; // chips labels
  final String? actionLabel;
  final bool completed;
  final String? completedAt;

  const Guideline({
    required this.id,
    required this.category,
    required this.tone,
    required this.tag,
    required this.title,
    required this.description,
    required this.meta,
    this.actionLabel,
    this.completed = false,
    this.completedAt,
  });

  Guideline copyWith({bool? completed, String? completedAt}) => Guideline(
    id: id,
    category: category,
    tone: tone,
    tag: tag,
    title: title,
    description: description,
    meta: meta,
    actionLabel: actionLabel,
    completed: completed ?? this.completed,
    completedAt: completed == false ? null : (completedAt ?? this.completedAt),
  );
}