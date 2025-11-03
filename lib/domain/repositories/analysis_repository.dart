import '../entities/assessment_entity.dart';

abstract class AnalysisRepository {
  Future<dynamic> analyzeAssessment(AssessmentEntity assessment);
}
