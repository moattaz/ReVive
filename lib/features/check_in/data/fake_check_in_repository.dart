import '../domain/entities/check_in_entry.dart';
import '../domain/repositories/check_in_repository.dart';

class FakeCheckInRepository implements CheckInRepository {
  @override
  Future<void> save(CheckInEntry entry) async =>
      Future.delayed(const Duration(milliseconds: 700));
}