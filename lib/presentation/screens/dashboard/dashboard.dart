import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sentinel_health/presentation/screens/dashboard/widgets/trend_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header avec profil et notification
              _buildHeader(context, theme, colorScheme),

              SizedBox(height: 32.h),

              // Titre principal
              Text(
                'Votre score de bien-être',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onBackground,
                ),
              ),

              SizedBox(height: 24.h),

              // Score circulaire
              _buildScoreCircle(context, theme, colorScheme),

              SizedBox(height: 32.h),

              // Titre des tendances
              Text(
                'Vos tendances récentes',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onBackground,
                ),
              ),

              SizedBox(height: 16.h),

              // Cartes de tendances
              TrendCard(
                context: context,
                theme: theme,
                colorScheme: colorScheme,
                icon: Icons.nightlight_round,
                iconColor: const Color(0xFFB695F8),
                title: 'Sommeil',
                subtitle: '7h en moyenne',
                value: '7h 30m',
                gradientColors: [
                  const Color(0xFF2D5F5D),
                  const Color(0xFF4A8F8C),
                  const Color(0xFFB8D4C8),
                ],
              ),

              SizedBox(height: 12.h),

              TrendCard(
                context: context,
                theme: theme,
                colorScheme: colorScheme,
                icon: Icons.directions_run,
                iconColor: const Color(0xFFFFA970),
                title: 'Activité',
                subtitle: 'Hier',
                value: '8 200 pas',
                gradientColors: [
                  const Color(0xFFE8B4A0),
                  const Color(0xFFD4A894),
                  const Color(0xFFC09C88),
                ],
              ),

              SizedBox(height: 12.h),

              TrendCard(
                context: context,
                theme: theme,
                colorScheme: colorScheme,
                icon: Icons.sentiment_satisfied_alt,
                iconColor: const Color(0xFF5CE1B4),
                title: 'Humeur',
                subtitle: 'Tendance globale',
                value: 'Stable',
                gradientColors: [
                  const Color(0xFFE8B4A0),
                  const Color(0xFFD4A894),
                  const Color(0xFFC09C88),
                ],
              ),

              SizedBox(height: 24.h),

              // Bouton "Démarrer l'évaluation"
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    context.go('/assessment');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.secondary,
                    foregroundColor: colorScheme.onSecondary,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    "Démarrer l'évaluation",
                    style: theme.textTheme.labelLarge,
                  ),
                ),
              ),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: colorScheme.primary.withOpacity(0.2),
              child: Icon(Icons.person, color: colorScheme.primary, size: 24.r),
            ),
            SizedBox(width: 12.w),
            Text(
              'Bonjour, Alex',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.onBackground,
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.notifications_outlined,
            color: colorScheme.onBackground,
            size: 24.r,
          ),
        ),
      ],
    );
  }

  Widget _buildScoreCircle(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Center(
      child: Column(
        children: [
          SizedBox(
            width: 200.w,
            height: 200.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Cercle de fond
                SizedBox(
                  width: 180.w,
                  height: 180.w,
                  child: CircularProgressIndicator(
                    value: 1.0,
                    strokeWidth: 12.w,
                    color: colorScheme.outline.withOpacity(0.1),
                  ),
                ),
                // Cercle de progression
                SizedBox(
                  width: 180.w,
                  height: 180.w,
                  child: CircularProgressIndicator(
                    value: 0.75,
                    strokeWidth: 12.w,
                    color: colorScheme.secondary,
                  ),
                ),
                // Score au centre
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '75',
                      style: theme.textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onBackground,
                        fontSize: 56.sp,
                      ),
                    ),
                    Text(
                      '/ 100',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Bon équilibre général',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
