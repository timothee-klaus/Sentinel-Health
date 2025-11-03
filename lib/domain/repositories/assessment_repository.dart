import '../entities/assessment_entity.dart';

abstract class AssessmentRepository {
  Future<AssessmentEntity> submitAssessment(AssessmentEntity assessment);
}
