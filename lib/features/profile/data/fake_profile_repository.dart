import '../domain/entities/profile_summary.dart';
import '../domain/repositories/profile_repository.dart';

class FakeProfileRepository implements ProfileRepository {
  @override
  Future<ProfileSummary> fetch() async => const ProfileSummary(
    name: 'Alex Morgan',
    role: 'Ph.D. Candidate',
    subtitle: 'Graduate Student • Computer Science & Cognitive AI',
    university: 'Stanford University',
    quarter: "Spring '25",
    phase: 'Stage 1: Stable',
    streak: '24 Days',
  );
}