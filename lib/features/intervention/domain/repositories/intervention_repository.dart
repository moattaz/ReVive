import '../entities/guideline.dart';

abstract class InterventionRepository {
  Future<List<Guideline>> fetchGuidelines();
}