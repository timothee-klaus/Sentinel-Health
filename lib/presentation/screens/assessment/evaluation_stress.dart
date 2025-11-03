import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DailyAssessmentScreen extends StatefulWidget {
  const DailyAssessmentScreen({super.key});

  @override
  State<DailyAssessmentScreen> createState() => _DailyAssessmentScreenState();
}

class _DailyAssessmentScreenState extends State<DailyAssessmentScreen> {
  int _stressLevel = 3; // 1-5 scale
  int _moodLevel = 3; // 1-5 scale

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Votre bilan du jour',
          style: theme.textTheme.headlineMedium,
        ),
        centerTitle: true,
        leading: IconButton(onPressed: () => GoRouter.of(context).pop(), icon: Icon(Icons.arrow_back)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            
            // Question 1: Comment vous sentez-vous
            Text(
              'Comment vous sentez-vous aujourd\'hui ?',
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.h),
            
            // Stress Level Section
            _buildStressSection(theme, colors),
            SizedBox(height: 32.h),
            
            // Mood Level Section
            _buildMoodSection(theme, colors),
            SizedBox(height: 20.h),
            
            // Next Button
            _buildNextButton(theme, colors),
          ],
        ),
      ),
    );
  }

  Widget _buildStressSection(ThemeData theme, ColorScheme colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Quel est votre niveau de stress ?',
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 16.h),
        
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: colors.surfaceVariant,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Faible', style: theme.textTheme.bodyMedium),
                  Text('Élevé', style: theme.textTheme.bodyMedium),
                ],
              ),
              Slider(
                value: _stressLevel.toDouble(),
                min: 1,
                max: 5,
                divisions: 4,
                onChanged: (value) {
                  setState(() {
                    _stressLevel = value.round();
                  });
                },
                activeColor: colors.primary,
                inactiveColor: colors.outline,
              ),
              
              Text(
                _getStressDescription(_stressLevel),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMoodSection(ThemeData theme, ColorScheme colors) {
    final moodOptions = [
      {'emoji': '😊', 'label': 'Très bien', 'value': 5},
      {'emoji': '🙂', 'label': 'Bien', 'value': 4},
      {'emoji': '😐', 'label': 'Neutre', 'value': 3},
      {'emoji': '😕', 'label': 'Bof', 'value': 2},
      {'emoji': '😞', 'label': 'Pas bien', 'value': 1},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quelle est votre humeur ?',
          style: theme.textTheme.titleMedium,
        ),
        SizedBox(height: 16.h),
        
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: colors.surfaceVariant,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: moodOptions.map((mood) {
              return _buildMoodOption(theme, colors, mood);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMoodOption(ThemeData theme, ColorScheme colors, Map<String, dynamic> mood) {
    final isSelected = _moodLevel == mood['value'];
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _moodLevel = mood['value'];
        });
      },
      child: Column(
        children: [
          Container(
            width: 48.w,
            height: 45.h,
            decoration: BoxDecoration(
              color: isSelected ? colors.primary.withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: isSelected ? colors.primary : Colors.transparent,
                width: 2.w,
              ),
            ),
            child: Center(
              child: Text(
                mood['emoji'],
                style: TextStyle(fontSize: 24.sp),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            mood['label'],
            style: theme.textTheme.bodySmall?.copyWith(
              color: isSelected ? colors.primary : colors.onSurfaceVariant,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton(ThemeData theme, ColorScheme colors) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Sauvegarder l'évaluation et naviguer
        },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          'Suivant',
          style: theme.textTheme.labelLarge?.copyWith(
            color: colors.onPrimary,
          ),
        ),
      ),
    );
  }

  String _getStressDescription(int level) {
    switch (level) {
      case 1:
        return 'Très détendu';
      case 2:
        return 'Plutôt calme';
      case 3:
        return 'Stress modéré';
      case 4:
        return 'Assez stressé';
      case 5:
        return 'Très stressé';
      default:
        return 'Niveau normal';
    }
  }
}