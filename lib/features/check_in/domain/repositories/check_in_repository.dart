import '../entities/check_in_entry.dart';

abstract class CheckInRepository {
  Future<void> save(CheckInEntry entry);
}