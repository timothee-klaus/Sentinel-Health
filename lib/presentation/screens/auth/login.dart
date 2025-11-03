import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sentinel_health/presentation/screens/auth/widgets/auth_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showPassword = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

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
                  'Connexion',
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
                          color: isDark
                              ? Colors.green.shade100
                              : colorScheme.primary.withOpacity(0.2),
                          height: 150.r,
                          width: 150.r,
                          child: isDark
                              ? Image.asset(
                                  'lib/assets/images/sentinel_health_logo_dark.png',
                                  fit: BoxFit.cover,
                                )
                              : Image.asset(
                                  'lib/assets/images/sentinel_health_logo-removebg-preview.png',
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Text(
                        'Ravi de vous revoir',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: colorScheme.onBackground,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Connectez-vous pour continuer à profiter de Sentinel Health et de ses services',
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
                  'Email',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onBackground,
                  ),
                ),
                SizedBox(height: 8.h),
                const AuthTextField(
                  hintText: 'Entrez votre adresse email',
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
                  hintText: 'Entrez votre mot de passe',
                  icon: Icons.lock_outline,
                  obscureText: !showPassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      showPassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () =>
                        setState(() => showPassword = !showPassword),
                  ),
                ),
                SizedBox(height: 8.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Mot de passe oublié ?',
                      style: theme.textTheme.bodySmall?.copyWith(
                        decoration: TextDecoration.underline,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      GoRouter.of(context).go('/home');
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
                      'Se connecter',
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
                        'Pas encore de compte ? ',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onBackground,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          GoRouter.of(context).go('/register');
                        },
                        child: Text(
                          "S'inscrire",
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
