import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'auth_service.dart';

enum _AuthMethod { email, phone }

/// Authentication screen supporting email/password, phone, and Google sign-in.
class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    this.authService = const MockAuthService(),
  });

  final AuthService authService;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _emailFormKey = GlobalKey<FormState>();
  final _phoneFormKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();

  _AuthMethod _method = _AuthMethod.email;
  bool _obscurePassword = true;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter your email address';
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailPattern.hasMatch(trimmed)) return 'Enter a valid email address';
    return null;
  }

  String? _validatePassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Enter your password';
    if (text.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? _validatePhone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10) return 'Enter a valid 10+ digit phone number';
    return null;
  }

  Future<void> _runAuth(Future<AuthResult> Function() action) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await action();
      if (!mounted) return;
      if (result.isSuccess) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
      } else {
        setState(() {
          _errorMessage = result.errorMessage ?? 'Sign-in failed. Please retry.';
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Something went wrong. Please try again.';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _submitEmail() {
    if (!(_emailFormKey.currentState?.validate() ?? false)) return;
    _runAuth(
      () => widget.authService.signInWithEmail(
        email: _emailController.text,
        password: _passwordController.text,
      ),
    );
  }

  void _submitPhone() {
    if (!(_phoneFormKey.currentState?.validate() ?? false)) return;
    _runAuth(
      () => widget.authService.signInWithPhone(
        phoneNumber: _phoneController.text,
      ),
    );
  }

  void _submitGoogle() {
    _runAuth(widget.authService.signInWithGoogle);
  }

  Future<void> _showPasswordRecoveryDialog() async {
    final submittedEmail = await showDialog<String>(
      context: context,
      builder: (_) => _PasswordRecoveryDialog(
        initialEmail: _emailController.text,
        validator: _validateEmail,
      ),
    );

    if (submittedEmail == null || !mounted) return;

    final result = await widget.authService.sendPasswordReset(
      email: submittedEmail,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.isSuccess
              ? 'Password reset link sent to $submittedEmail'
              : result.errorMessage ?? 'Unable to send reset link.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.sm),
              Icon(
                AppIcons.brandFilled,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Access your Callora community',
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Coordinate with neighbors and manage emergency contacts safely.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              SegmentedButton<_AuthMethod>(
                segments: const [
                  ButtonSegment(
                    value: _AuthMethod.email,
                    label: Text('Email'),
                    icon: Icon(Icons.email_outlined),
                  ),
                  ButtonSegment(
                    value: _AuthMethod.phone,
                    label: Text('Phone'),
                    icon: Icon(Icons.phone_outlined),
                  ),
                ],
                selected: {_method},
                onSelectionChanged: _isLoading
                    ? null
                    : (selection) => setState(() {
                          _method = selection.first;
                          _errorMessage = null;
                        }),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_errorMessage != null) ...[
                Semantics(
                  liveRegion: true,
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.emergencyContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: AppColors.emergency,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: const TextStyle(color: AppColors.emergency),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              CalloraCard(
                child: _method == _AuthMethod.email
                    ? _buildEmailForm()
                    : _buildPhoneForm(),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    child: Text('OR', style: textTheme.labelSmall),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              CalloraSecondaryButton(
                label: 'Continue with Google',
                icon: Icons.g_mobiledata,
                onPressed: _isLoading ? null : _submitGoogle,
              ),
              if (_isLoading) ...[
                const SizedBox(height: AppSpacing.md),
                const Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmailForm() {
    return Form(
      key: _emailFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email Address',
              hintText: 'you@example.com',
              prefixIcon: Icon(Icons.email_outlined),
            ),
            validator: _validateEmail,
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            validator: _validatePassword,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _isLoading ? null : _showPasswordRecoveryDialog,
              child: const Text('Forgot password?'),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          CalloraPrimaryButton(
            label: 'Sign In with Email',
            onPressed: _isLoading ? null : _submitEmail,
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneForm() {
    return Form(
      key: _phoneFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              hintText: '+91 98765 43210',
              prefixIcon: Icon(Icons.phone_outlined),
            ),
            validator: _validatePhone,
          ),
          const SizedBox(height: AppSpacing.md),
          CalloraPrimaryButton(
            label: 'Continue with Phone',
            onPressed: _isLoading ? null : _submitPhone,
          ),
        ],
      ),
    );
  }
}

class _PasswordRecoveryDialog extends StatefulWidget {
  const _PasswordRecoveryDialog({
    required this.initialEmail,
    required this.validator,
  });

  final String initialEmail;
  final String? Function(String?) validator;

  @override
  State<_PasswordRecoveryDialog> createState() =>
      _PasswordRecoveryDialogState();
}

class _PasswordRecoveryDialogState extends State<_PasswordRecoveryDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Reset Password'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email Address',
            hintText: 'you@example.com',
          ),
          validator: widget.validator,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState?.validate() ?? false) {
              Navigator.of(context).pop(_controller.text.trim());
            }
          },
          child: const Text('Send Link'),
        ),
      ],
    );
  }
}
