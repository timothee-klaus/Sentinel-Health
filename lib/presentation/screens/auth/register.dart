import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sentinel_health/presentation/screens/auth/widgets/auth_textfield.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool showPassword = false;
  bool showConfirmPassword = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 24.h),
                Text(
                  'Inscription',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onBackground.withOpacity(0.6),
                  ),
                ),
                SizedBox(height: 10.h),
                Center(
                  child: Column(
                    children: [
                      ClipOval(
                        child: Container(
                          color: colorScheme.primary.withOpacity(0.2),
                          height: 150.r,
                          width: 150.r,
                          child: Image.asset(
                            'lib/assets/images/sentinel_health_logo-removebg-preview.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Text(
                        'Créez votre compte',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: colorScheme.onBackground,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Commencez votre parcours vers un meilleur bien-être.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onBackground,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32.h),
                Text(
                  'Nom complet',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onBackground,
                  ),
                ),
                SizedBox(height: 8.h),
                const AuthTextField(
                  hintText: 'Entrez votre nom complet',
                  icon: Icons.person_outline,
                ),
                SizedBox(height: 20.h),
                Text(
                  'Adresse e-mail',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onBackground,
                  ),
                ),
                SizedBox(height: 8.h),
                const AuthTextField(
                  hintText: 'exemple@email.com',
                  icon: Icons.email_outlined,
                ),
                SizedBox(height: 20.h),
                Text(
                  'Mot de passe',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onBackground,
                  ),
                ),
                SizedBox(height: 8.h),
                AuthTextField(
                  hintText: 'Créez un mot de passe sécurisé',
                  icon: Icons.lock_outline,
                  obscureText: !showPassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      showPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () =>
                        setState(() => showPassword = !showPassword),
                  ),
                ),
                SizedBox(height: 20.h),
                Text(
                  'Confirmer le mot de passe',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onBackground,
                  ),
                ),
                SizedBox(height: 8.h),
                AuthTextField(
                  hintText: 'Retapez votre mot de passe',
                  icon: Icons.lock_outline,
                  obscureText: !showConfirmPassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      showConfirmPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () => setState(
                        () => showConfirmPassword = !showConfirmPassword),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "En vous inscrivant, vous acceptez nos Conditions d'utilisation.",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onBackground.withOpacity(0.6),
                  ),
                ),
                SizedBox(height: 16.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      GoRouter.of(context).push('/profile-setup');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      "S'inscrire",
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Déjà un compte ? ',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onBackground,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          GoRouter.of(context).go('/login');
                        },
                        child: Text(
                          'Se connecter',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}