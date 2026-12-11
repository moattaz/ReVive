const _days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

String todayLabel(DateTime d) => '${_days[d.weekday - 1]}, ${_months[d.month - 1]} ${d.day}';

String greeting(DateTime d) =>
    d.hour < 12 ? 'Good morning' : (d.hour < 18 ? 'Good afternoon' : 'Good evening');

String relativeTime(DateTime utc) {
  final diff = DateTime.now().toUtc().difference(utc.toUtc());
  if (diff.inMinutes < 1) return 'just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} h ago';
  final d = diff.inDays;
  return d == 1 ? 'yesterday' : '$d days ago';
}
String monthYear(DateTime d) => '${_months[d.month - 1]} ${d.year}';

/// "2026-12-09" → "Dec 9, 2026"
String prettyDate(String ymd) {
  final p = ymd.split('-');
  if (p.length != 3) return ymd;
  final m = int.tryParse(p[1]);
  final d = int.tryParse(p[2]);
  if (m == null || d == null || m < 1 || m > 12) return ymd;
  return '${_months[m - 1]} $d, ${p[0]}';
}