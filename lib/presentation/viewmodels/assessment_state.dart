class AssessmentState {
  final String userId;
  final String bedtime;
  final String wakeTime;
  final int sleepQuality;

  final bool didExercise;
  final String exerciseType;
  final int exerciseMinutes;
  final String exerciseIntensity;

  final String foodDescription;
  final bool hadThreeMeals;
  final bool hadFruitsVegetables;

  final int waterGlasses;
  final int waterMl;

  final int moodScore;
  final int stressLevel;
  final String moodDescription;

  final bool isLoading;
  final dynamic analysis;

  AssessmentState({
    required this.userId,
    required this.bedtime,
    required this.wakeTime,
    required this.sleepQuality,
    required this.didExercise,
    required this.exerciseType,
    required this.exerciseMinutes,
    required this.exerciseIntensity,
    required this.foodDescription,
    required this.hadThreeMeals,
    required this.hadFruitsVegetables,
    required this.waterGlasses,
    required this.waterMl,
    required this.moodScore,
    required this.stressLevel,
    required this.moodDescription,
    required this.isLoading,
    required this.analysis,
  });

  factory AssessmentState.initial(String userId) {
    return AssessmentState(
      userId: userId,
      bedtime: '',
      wakeTime: '',
      sleepQuality: 0,
      didExercise: false,
      exerciseType: '',
      exerciseMinutes: 0,
      exerciseIntensity: '',
      foodDescription: '',
      hadThreeMeals: false,
      hadFruitsVegetables: false,
      waterGlasses: 0,
      waterMl: 0,
      moodScore: 0,
      stressLevel: 0,
      moodDescription: '',
      isLoading: false,
      analysis: null,
    );
  }

  AssessmentState copyWith({
    String? bedtime,
    String? wakeTime,
    int? sleepQuality,
    bool? didExercise,
    String? exerciseType,
    int? exerciseMinutes,
    String? exerciseIntensity,
    String? foodDescription,
    bool? hadThreeMeals,
    bool? hadFruitsVegetables,
    int? waterGlasses,
    int? waterMl,
    int? moodScore,
    int? stressLevel,
    String? moodDescription,
    bool? isLoading,
    dynamic analysis,
  }) {
    return AssessmentState(
      userId: userId,
      bedtime: bedtime ?? this.bedtime,
      wakeTime: wakeTime ?? this.wakeTime,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      didExercise: didExercise ?? this.didExercise,
      exerciseType: exerciseType ?? this.exerciseType,
      exerciseMinutes: exerciseMinutes ?? this.exerciseMinutes,
      exerciseIntensity: exerciseIntensity ?? this.exerciseIntensity,
      foodDescription: foodDescription ?? this.foodDescription,
      hadThreeMeals: hadThreeMeals ?? this.hadThreeMeals,
      hadFruitsVegetables: hadFruitsVegetables ?? this.hadFruitsVegetables,
      waterGlasses: waterGlasses ?? this.waterGlasses,
      waterMl: waterMl ?? this.waterMl,
      moodScore: moodScore ?? this.moodScore,
      stressLevel: stressLevel ?? this.stressLevel,
      moodDescription: moodDescription ?? this.moodDescription,
      isLoading: isLoading ?? this.isLoading,
      analysis: analysis ?? this.analysis,
    );
  }
}
