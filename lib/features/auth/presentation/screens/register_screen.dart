import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/theme/app_spacing.dart';
import 'package:task_manager/core/utils/validators.dart';
import 'package:task_manager/core/widgets/branded_mark.dart';
import 'package:task_manager/core/widgets/password_field.dart';
import 'package:task_manager/features/auth/presentation/bloc/auth_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    context.read<AuthBloc>().add(
      AuthEvent.registerRequested(
        email: _emailController.text,
        password: _passwordController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text('Create account')),
      body: SafeArea(
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final loading = state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );
            final message = state.maybeWhen(
              unauthenticated: (message) => message,
              orElse: () => null,
            );
            return LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: AppSpacing.pageInsets,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - (AppSpacing.page * 2),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Center(child: BrandedMark(size: 56)),
                              const SizedBox(height: AppSpacing.xl),
                              Text(
                                'Join Task Manager',
                                style: textTheme.headlineSmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                'Create an account to keep tasks in sync.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurface.withValues(
                                    alpha: 0.7,
                                  ),
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: AppSpacing.xxl),
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: const InputDecoration(
                                  labelText: 'Email',
                                  prefixIcon: Icon(Icons.mail_outline_rounded),
                                ),
                                validator: Validators.requiredEmail,
                                enabled: !loading,
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              PasswordField(
                                controller: _passwordController,
                                validator: (value) =>
                                    Validators.requiredPassword(
                                      value,
                                      minLength: 6,
                                    ),
                                enabled: !loading,
                              ),
                              if (message != null) ...[
                                const SizedBox(height: AppSpacing.md),
                                Text(
                                  message,
                                  style: TextStyle(color: scheme.error),
                                ),
                              ],
                              const SizedBox(height: AppSpacing.xxl),
                              FilledButton(
                                onPressed: loading ? null : _submit,
                                child: loading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text('Register'),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              TextButton(
                                onPressed: loading
                                    ? null
                                    : () => context.go('/login'),
                                child: Text.rich(
                                  TextSpan(
                                    text: 'Already have an account? ',
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: scheme.onSurface.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'Sign in',
                                        style: textTheme.bodyMedium?.copyWith(
                                          color: scheme.primary,
                                          fontWeight: FontWeight.w700,
                                          decoration: TextDecoration.underline,
                                          decorationColor: scheme.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
