import 'package:sentinel_health/presentation/viewmodels/assessment_state.dart';

class AssessmentEntity {
  final String userId;
  final DateTime assessmentDate;

  final String bedtime;
  final String wakeTime;
  final Duration sleepDuration;
  final int sleepQuality;

  final bool didExercise;
  final String exerciseType;
  final Duration exerciseDuration;
  final String exerciseIntensity;

  final String foodDescription;
  final bool hadThreeMeals;
  final bool hadFruitsVegetables;

  final int waterGlasses;
  final int waterMl;

  final int moodScore;
  final int stressLevel;
  final String moodDescription;

  final DateTime completedAt;
  final bool isComplete;
  final bool offlineCreated;
  final DateTime? syncedAt;

  AssessmentEntity({
    required this.userId,
    required this.assessmentDate,
    required this.bedtime,
    required this.wakeTime,
    required this.sleepDuration,
    required this.sleepQuality,
    required this.didExercise,
    required this.exerciseType,
    required this.exerciseDuration,
    required this.exerciseIntensity,
    required this.foodDescription,
    required this.hadThreeMeals,
    required this.hadFruitsVegetables,
    required this.waterGlasses,
    required this.waterMl,
    required this.moodScore,
    required this.stressLevel,
    required this.moodDescription,
    required this.completedAt,
    required this.isComplete,
    required this.offlineCreated,
    this.syncedAt,
  });

  factory AssessmentEntity.fromState(AssessmentState state) {
    return AssessmentEntity(
      userId: state.userId,
      assessmentDate: DateTime.now(),
      bedtime: state.bedtime,
      wakeTime: state.wakeTime,
      sleepDuration: Duration(hours: 8), // à calculer selon les heures
      sleepQuality: state.sleepQuality,
      didExercise: state.didExercise,
      exerciseType: state.exerciseType,
      exerciseDuration: Duration(minutes: state.exerciseMinutes),
      exerciseIntensity: state.exerciseIntensity,
      foodDescription: state.foodDescription,
      hadThreeMeals: state.hadThreeMeals,
      hadFruitsVegetables: state.hadFruitsVegetables,
      waterGlasses: state.waterGlasses,
      waterMl: state.waterMl,
      moodScore: state.moodScore,
      stressLevel: state.stressLevel,
      moodDescription: state.moodDescription,
      completedAt: DateTime.now(),
      isComplete: true,
      offlineCreated: false,
      syncedAt: null,
    );
  }
}
