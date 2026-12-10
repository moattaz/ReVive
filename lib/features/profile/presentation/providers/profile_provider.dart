import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_profile_repository.dart';
import '../../domain/entities/profile_summary.dart';
import '../../domain/repositories/profile_repository.dart';

final profileRepositoryProvider =
Provider<ProfileRepository>((ref) => FakeProfileRepository());

class ProfileState {
  final ProfileSummary profile;
  final bool circadian;
  final bool glow;
  final bool examSilent;
  final int frequency;   // 0 Daily Evening, 1 Twice Daily, 2 Adaptive AI
  final int sensitivity; // 0 Conservative, 1 Balanced, 2 High

  const ProfileState({
    required this.profile,
    this.circadian = true,
    this.glow = true,
    this.examSilent = true,
    this.frequency = 0,
    this.sensitivity = 1,
  });

  ProfileState copyWith({bool? circadian, bool? glow, bool? examSilent, int? frequency, int? sensitivity}) =>
      ProfileState(
        profile: profile,
        circadian: circadian ?? this.circadian,
        glow: glow ?? this.glow,
        examSilent: examSilent ?? this.examSilent,
        frequency: frequency ?? this.frequency,
        sensitivity: sensitivity ?? this.sensitivity,
      );
}

class ProfileNotifier extends AsyncNotifier<ProfileState> {
  @override
  Future<ProfileState> build() async =>
      ProfileState(profile: await ref.read(profileRepositoryProvider).fetch());

  void _update(ProfileState Function(ProfileState s) f) => state = state.whenData(f);

  void setCircadian(bool v) => _update((s) => s.copyWith(circadian: v));
  void setGlow(bool v) => _update((s) => s.copyWith(glow: v));
  void setExamSilent(bool v) => _update((s) => s.copyWith(examSilent: v));
  void setFrequency(int v) => _update((s) => s.copyWith(frequency: v));
  void setSensitivity(int v) => _update((s) => s.copyWith(sensitivity: v));
}

final profileProvider = AsyncNotifierProvider<ProfileNotifier, ProfileState>(ProfileNotifier.new);