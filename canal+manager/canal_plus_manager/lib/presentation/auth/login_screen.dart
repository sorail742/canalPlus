import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_button.dart';
import 'auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() async {
    if (_formKey.currentState!.validate()) {
      final success = await ref.read(authProvider.notifier).login(
            _loginController.text.trim(),
            _passwordController.text,
          );

      if (!success && mounted) {
        final authState = ref.read(authProvider);
        if (authState.hasError) {
           ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(authState.error.toString())),
          );
        } else {
           ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Identifiant ou mot de passe incorrect')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final isLoading = authState.isLoading;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.gradientDark,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    'CANAL+',
                    style: AppTextStyles.displayLarge.copyWith(
                      color: AppColors.canalRed,
                      letterSpacing: 2,
                    ),
                  ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.xl),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceCard,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppDimensions.radiusXl),
                  ),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Connexion',
                        style: AppTextStyles.displayMedium,
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      Text(
                        'Canal+ Manager',
                        style: AppTextStyles.titleLarge.copyWith(
                          color: AppColors.canalRed,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xl),
                      AppTextField(
                        controller: _loginController,
                        label: 'Identifiant',
                        prefixIcon: Icons.person_outline,
                        validator: (v) => v!.isEmpty ? 'Requis' : null,
                      ),
                      const SizedBox(height: AppDimensions.md),
                      AppTextField(
                        controller: _passwordController,
                        label: 'Mot de passe',
                        prefixIcon: Icons.lock_outline,
                        obscureText: _obscurePassword,
                        suffixIcon: _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        onSuffixIconTap: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        validator: (v) => v!.isEmpty ? 'Requis' : null,
                      ),
                      const SizedBox(height: AppDimensions.xl),
                      AppButton(
                        label: 'Se connecter',
                        isLoading: isLoading,
                        onPressed: _onLogin,
                      ),
                      const SizedBox(height: AppDimensions.xl),
                      Center(
                        child: Text(
                          'v1.0.0',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().slideY(begin: 1.0, curve: Curves.easeOutQuart),
            ],
          ),
        ),
      ),
    );
  }
}