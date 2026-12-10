class ProfileSummary {
  final String name;
  final String role;
  final String subtitle;
  final String university;
  final String quarter;
  final String phase;
  final String streak;

  const ProfileSummary({
    required this.name,
    required this.role,
    required this.subtitle,
    required this.university,
    required this.quarter,
    required this.phase,
    required this.streak,
  });

  String get initial => name.isEmpty ? '?' : name[0].toUpperCase();
}