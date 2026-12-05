import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:student_profile_application/app/app_routes.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/data/student_profile_data.dart';
import 'package:student_profile_application/models/student_profile.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/widgets/common/app_brand_mark.dart';

/// Animated launch screen that initializes portfolio assets and routes to Home.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.minimumDisplayDuration = const Duration(milliseconds: 1400),
  });

  final Duration minimumDisplayDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _progressController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _progressAnimation;

  Timer? _navigationTimer;
  bool _initializationStarted = false;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _progressController = AnimationController(
      vsync: this,
      duration: widget.minimumDisplayDuration,
    );

    final CurvedAnimation entranceCurve = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(entranceCurve);
    _scaleAnimation = Tween<double>(begin: 0.92, end: 1).animate(entranceCurve);
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(entranceCurve);
    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOutCubic,
    );

    _entranceController.forward();
    _progressController.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initializationStarted) {
      _initializationStarted = true;
      unawaited(_initializeAndNavigate());
    }
  }

  Future<void> _initializeAndNavigate() async {
    final StudentProfile profile = StudentProfileData.current;
    unawaited(_safePrecache(profile.brandMarkAssetPath));
    unawaited(_safePrecache(profile.avatarAssetPath));

    _navigationTimer = Timer(widget.minimumDisplayDuration, () {
      if (!mounted) return;
      final bool isCurrentRoute = ModalRoute.of(context)?.isCurrent ?? true;
      if (!isCurrentRoute) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    });
  }

  Future<void> _safePrecache(String assetPath) async {
    try {
      await precacheImage(AssetImage(assetPath), context);
    } catch (_) {
      // Fallbacks handle missing assets without blocking app startup.
    }
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _entranceController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final StudentProfile profile = StudentProfileData.current;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.midnightNavy,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xl,
                  vertical: AppSpacing.xxl,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - (AppSpacing.xxl * 2))
                        .clamp(0.0, double.infinity),
                  ),
                  child: Center(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: ScaleTransition(
                          scale: _scaleAnimation,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              AppBrandMark(
                                assetPath: profile.brandMarkAssetPath,
                                size: 88,
                                borderRadius: 24,
                              ),
                              const SizedBox(height: AppSpacing.xl),
                              Text(
                                profile.appName,
                                textAlign: TextAlign.center,
                                style: AppTypography.display(
                                  fontSize: 34,
                                  weight: 700,
                                  color: AppColors.textOnDark,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                profile.portfolioLabel.toUpperCase(),
                                textAlign: TextAlign.center,
                                style: AppTypography.body(
                                  fontSize: 11.5,
                                  weight: 600,
                                  color: AppColors.champagneLight,
                                  letterSpacing: 1.8,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xl),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.lg,
                                  vertical: AppSpacing.sm,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.deepSlate,
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(
                                    color: AppColors.darkHairlineBorder,
                                  ),
                                ),
                                child: Text(
                                  profile.fullName,
                                  textAlign: TextAlign.center,
                                  style: AppTypography.body(
                                    fontSize: 13.5,
                                    weight: 600,
                                    color: AppColors.textOnDark,
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                profile.internshipTrack,
                                textAlign: TextAlign.center,
                                style: AppTypography.body(
                                  fontSize: 12.5,
                                  weight: 500,
                                  color: AppColors.textOnDarkMuted,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xxl),
                              SizedBox(
                                width: 148,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(99),
                                  child: AnimatedBuilder(
                                    animation: _progressAnimation,
                                    builder: (context, _) {
                                      return LinearProgressIndicator(
                                        value: _progressAnimation.value,
                                        minHeight: 3,
                                        backgroundColor: AppColors.deepSlate,
                                        valueColor:
                                            const AlwaysStoppedAnimation<Color>(
                                          AppColors.champagne,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                'Preparing portfolio...',
                                style: AppTypography.body(
                                  fontSize: 12,
                                  weight: 500,
                                  color: AppColors.textOnDarkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
