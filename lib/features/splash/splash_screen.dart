import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/session_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';

/// Polished splash screen introducing Callora and resolving startup routing.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.sessionResolver = const DefaultSessionResolver(),
    this.splashDelay = const Duration(milliseconds: 1200),
    this.autoNavigate = true,
  });

  final SessionResolver sessionResolver;
  final Duration splashDelay;
  final bool autoNavigate;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  String _statusLabel = 'Preparing your community...';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();

    if (widget.autoNavigate) {
      _resolveAndNavigate();
    }
  }

  Future<void> _resolveAndNavigate() async {
    await Future<void>.delayed(widget.splashDelay);
    if (!mounted) return;

    final status = await widget.sessionResolver.resolve();
    if (!mounted) return;
    if (ModalRoute.of(context)?.isCurrent == false) return;

    final nextRoute = switch (status) {
      SessionStatus.authenticated => AppRoutes.home,
      SessionStatus.needsOnboarding => AppRoutes.onboarding,
      SessionStatus.unauthenticated => AppRoutes.auth,
    };

    setState(() {
      _statusLabel = switch (status) {
        SessionStatus.authenticated => 'Opening dashboard...',
        SessionStatus.needsOnboarding => 'Setting up your profile...',
        SessionStatus.unauthenticated => 'Redirecting to sign in...',
      };
    });

    Navigator.of(context).pushReplacementNamed(nextRoute);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gradientColors = isDark
        ? [AppColors.darkBackground, AppColors.primaryDark]
        : [AppColors.primaryDark, AppColors.primary];

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: AppSpacing.screenPadding,
            child: Column(
              children: [
                const Spacer(flex: 3),
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Semantics(
                          label: 'Callora shield logo',
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.16),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusLg),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.35),
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              AppIcons.brandFilled,
                              size: 52,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          AppConstants.appName,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          AppConstants.appTagline,
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(flex: 2),
                Semantics(
                  liveRegion: true,
                  child: Column(
                    children: [
                      const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        _statusLabel,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'v${AppConstants.appVersion}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.65),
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
