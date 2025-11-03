import '../entities/assessment_entity.dart';
import '../repositories/analysis_repository.dart';

class AnalyzeAssessmentUseCase {
  final AnalysisRepository repository;

  AnalyzeAssessmentUseCase(this.repository);

  Future<dynamic> call(AssessmentEntity assessment) async {
    return await repository.analyzeAssessment(assessment);
  }
}
