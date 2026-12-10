import '../entities/profile_summary.dart';

abstract class ProfileRepository {
  Future<ProfileSummary> fetch();
}