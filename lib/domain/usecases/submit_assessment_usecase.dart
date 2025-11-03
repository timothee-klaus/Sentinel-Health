import '../entities/assessment_entity.dart';
import '../repositories/assessment_repository.dart';

class SubmitAssessmentUseCase {
  final AssessmentRepository repository;

  SubmitAssessmentUseCase(this.repository);

  Future<AssessmentEntity> call(AssessmentEntity assessment) async {
    return await repository.submitAssessment(assessment);
  }
}
