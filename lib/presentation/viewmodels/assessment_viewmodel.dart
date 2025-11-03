import 'package:flutter/material.dart';
import '../../domain/usecases/submit_assessment_usecase.dart';
import '../../domain/usecases/analyze_assessment_usecase.dart';
import '../../domain/entities/assessment_entity.dart';
import 'assessment_state.dart';

class AssessmentViewModel extends ChangeNotifier {
  final SubmitAssessmentUseCase submitAssessment;
  final AnalyzeAssessmentUseCase analyzeAssessment;

  AssessmentState _state = AssessmentState.initial(""); //Je dois remplacer plus tard par l'userId
  AssessmentState get state => _state;

  AssessmentViewModel({
    required this.submitAssessment,
    required this.analyzeAssessment,
  });

  void updateSleep({required String bedtime, required String wakeTime}) {
    _state = _state.copyWith(bedtime: bedtime, wakeTime: wakeTime);
    notifyListeners();
  }

  void updateMood(int moodScore) {
    _state = _state.copyWith(moodScore: moodScore);
    notifyListeners();
  }

  Future<void> submit() async {
    _state = _state.copyWith(isLoading: true);
    notifyListeners();

    final entity = AssessmentEntity.fromState(_state);
    final result = await submitAssessment(entity);
    final analysis = await analyzeAssessment(result);

    _state = _state.copyWith(
      isLoading: false,
      analysis: analysis,
    );
    notifyListeners();
  }
}
