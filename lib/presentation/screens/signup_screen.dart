import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/utils/snackbar_utils.dart';
import '../../global/global_circular_loader.dart';
import '../../global/global_variables.dart';
import '../widgets/recaptcha_v2_custom.dart';
import '../bloc/auth/auth_bloc.dart';
import '../widgets/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  final VoidCallback onNavigateToLogin;

  const SignupScreen({super.key, required this.onNavigateToLogin});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final RecaptchaV2CustomController _recaptchaController =
      RecaptchaV2CustomController();

  bool _captchaVerified = false;
  String? _captchaError;
  String? _captchaToken;

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: AppTheme.longAnimationDuration,
      vsync: this,
    );

    _slideController = AnimationController(
      duration: AppTheme.longAnimationDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController, curve: AppTheme.enteringCurve),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: AppTheme.enteringCurve),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _recaptchaController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  // ---------------- VALIDATIONS ----------------

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) return 'This field is required';
    if (value.length < 2) return 'Must be at least 2 characters';
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    final regex = RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+');
    if (!regex.hasMatch(value)) return 'Enter valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password required';
    if (value.length < 6) return 'Minimum 6 characters required';
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Confirm password';
    if (value != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (!_captchaVerified) {
        print('[reCAPTCHA] Submit blocked: captcha not verified');
        setState(() {
          _captchaError =
              'Captcha not verified. Complete the challenge and try again.';
        });
        print('[reCAPTCHA] Error message: $_captchaError');
        return;
      }

      if (_captchaToken == null || _captchaToken!.trim().isEmpty) {
        print('[reCAPTCHA] Submit blocked: captcha token missing');
        setState(() {
          _captchaError =
              'Captcha token missing. Please complete captcha again.';
        });
        return;
      }

      context.read<AuthBloc>().add(
        RegisterUserEvent(
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          captchaToken: _captchaToken!.trim(),
        ),
      );
    }
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveUtils.getResponsivePadding(context);
    final recaptchaSupportedPlatform =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    final recaptchaConfigured =
        recaptchaSiteKey.trim().isNotEmpty && recaptchaSupportedPlatform;

    return Scaffold(
      backgroundColor: AppTheme.pageBg,
      body: Stack(
        children: [
          Center(
            child: SingleChildScrollView(
              padding: padding,
              physics: const BouncingScrollPhysics(),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 26,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: AppTheme.softShadow,
                      ),
                      child: BlocListener<AuthBloc, AuthState>(
                        listener: (context, state) {
                          if (state is AuthSuccess) {
                            SnackbarUtils.showSuccessSnackbar(
                              context,
                              message: 'Account created successfully!',
                            );
                            Future.delayed(const Duration(seconds: 1), () {
                              if (mounted) {
                                Navigator.of(
                                  context,
                                ).pushReplacementNamed('/login');
                              }
                            });
                          } else if (state is AuthFailure) {
                            print('[Signup] Auth failure: ${state.message}');
                            SnackbarUtils.showErrorSnackbar(
                              context,
                              message: state.message,
                            );
                          }
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildHeader(context),
                            const SizedBox(height: 24),

                            Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildField(
                                          label: 'First Name',
                                          controller: _firstNameController,
                                          validator: _validateName,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: _buildField(
                                          label: 'Last Name',
                                          controller: _lastNameController,
                                          validator: _validateName,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 18),

                                  _buildField(
                                    label: 'Email',
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    validator: _validateEmail,
                                  ),
                                  const SizedBox(height: 18),

                                  _buildField(
                                    label: 'Password',
                                    controller: _passwordController,
                                    obscureText: _obscurePassword,
                                    validator: _validatePassword,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                      ),
                                      onPressed:
                                          () => setState(
                                            () =>
                                                _obscurePassword =
                                                    !_obscurePassword,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),

                                  _buildField(
                                    label: 'Confirm Password',
                                    controller: _confirmPasswordController,
                                    obscureText: _obscureConfirmPassword,
                                    validator: _validateConfirmPassword,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureConfirmPassword
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                      ),
                                      onPressed:
                                          () => setState(
                                            () =>
                                                _obscureConfirmPassword =
                                                    !_obscureConfirmPassword,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),

                                  if (recaptchaConfigured)
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        RecaptchaV2Custom(
                                          apiKey: recaptchaSiteKey,
                                          apiSecret: recaptchaSecretKey,
                                          controller: _recaptchaController,
                                          onTokenReceived: (token) {
                                            setState(() {
                                              _captchaToken = token;
                                            });
                                            print(
                                              '[reCAPTCHA] TOKEN received (${token.length} chars)',
                                            );
                                          },
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 2,
                                          ),
                                          onVerifiedError: (err) {
                                            print('[reCAPTCHA] ERROR: $err');
                                            setState(() {
                                              _captchaVerified = false;
                                              _captchaError = err.toString();
                                              _captchaToken = null;
                                            });
                                          },
                                          onVerifiedSuccessfully: (success) {
                                            print(
                                              '[reCAPTCHA] SUCCESS: $success',
                                            );

                                            setState(() {
                                              _captchaVerified = success;
                                              _captchaError =
                                                  success
                                                      ? null
                                                      : 'Captcha verification failed. Try again.';
                                            });
                                          },
                                        ),
                                      ],
                                    )
                                  else
                                    const Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'reCAPTCHA is supported only on Android runtime.',
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                  if (_captchaError != null)
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        _captchaError!,
                                        style: const TextStyle(
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                  if (recaptchaConfigured)
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        _captchaVerified
                                            ? 'Captcha verified successfully.'
                                            : 'Please complete captcha verification.',
                                        style: TextStyle(
                                          color:
                                              _captchaVerified
                                                  ? Colors.green
                                                  : Colors.orange,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 14),

                                  _buildSignupButton(),
                                  const SizedBox(height: 18),

                                  _buildLoginLink(context),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        CircularImageLoader(
          imagePath: 'lib/assets/images/logo.jpg',
          radius: 75,
          backgroundColor: Colors.white,
          isAsset: true,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 18),
        Text(
          'Create Account',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.headingText,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Join us to start shopping',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppTheme.normalText),
        ),
      ],
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return CustomTextField(
      label: label,
      hint: label,
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      suffixIcon: suffixIcon,
    );
  }

  Widget _buildSignupButton() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return SizedBox(
          height: 56,
          child: GestureDetector(
            onTap: isLoading ? null : _submitForm,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors:
                      isLoading
                          ? [Colors.grey.shade500, Colors.grey.shade700]
                          : [
                            AppTheme.primaryOrange,
                            AppTheme.primaryOrange.withOpacity(0.9),
                          ],
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryOrange.withOpacity(0.25),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(
                child:
                    isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                          'Create Account',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoginLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account? ',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        GestureDetector(
          onTap: widget.onNavigateToLogin,
          child: Text(
            'Sign In',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.primaryOrange,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
