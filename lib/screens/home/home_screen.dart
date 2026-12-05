import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_routes.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/data/student_profile_data.dart';
import 'package:student_profile_application/models/student_profile.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/utils/responsive_layout.dart';
import 'package:student_profile_application/widgets/common/app_brand_mark.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';
import 'package:student_profile_application/widgets/common/portfolio_navigation_tile.dart';
import 'package:student_profile_application/widgets/common/section_header.dart';
import 'package:student_profile_application/widgets/profile/profile_hero_card.dart';

/// Primary portfolio dashboard presenting identity, quick overview, and navigation.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    final CurvedAnimation curve = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(curve);
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.025),
      end: Offset.zero,
    ).animate(curve);
    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  void _openRoute(String routeName) {
    Navigator.of(context).pushNamed(routeName);
  }

  @override
  Widget build(BuildContext context) {
    final StudentProfile profile = StudentProfileData.current;
    final double sectionGap = ResponsiveLayout.sectionGap(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: ResponsiveLayout.horizontalPadding(context),
        title: Row(
          children: <Widget>[
            AppBrandMark(
              assetPath: profile.brandMarkAssetPath,
              size: 36,
              borderRadius: 10,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    profile.appName,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.display(
                      fontSize: 19,
                      weight: 700,
                      color: AppColors.midnightNavy,
                      height: 1.1,
                    ),
                  ),
                  Text(
                    profile.portfolioLabel,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body(
                      fontSize: 11.5,
                      weight: 500,
                      color: AppColors.textMuted,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: <Widget>[
          Padding(
            padding: EdgeInsets.only(
              right: ResponsiveLayout.horizontalPadding(context) - 4,
            ),
            child: IconButton(
              onPressed: () => _openRoute(AppRoutes.profile),
              tooltip: 'Open Student Profile',
              style: IconButton.styleFrom(
                backgroundColor: AppColors.pureCard,
                foregroundColor: AppColors.midnightNavy,
                minimumSize: const Size(48, 48),
                side: const BorderSide(color: AppColors.hairlineBorder),
              ),
              icon: const Icon(Icons.person_outline_rounded, size: 20),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(
                top: AppSpacing.md,
                bottom: AppSpacing.xxl,
              ),
              child: ResponsiveContentContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    ProfileHeroCard(
                      profile: profile,
                      onViewProfile: () => _openRoute(AppRoutes.profile),
                    ),
                    SizedBox(height: sectionGap),
                    const SectionHeader(
                      eyebrow: 'Quick Overview',
                      title: 'Academic & Track Snapshot',
                      subtitle:
                          'Centralized overview populated from your student profile record.',
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _OverviewCardsGrid(profile: profile),
                    SizedBox(height: sectionGap),
                    const SectionHeader(
                      eyebrow: 'Navigation',
                      title: 'Explore Portfolio',
                      subtitle:
                          'Navigate directly to detailed sections of your portfolio.',
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ...StudentProfileData.homeDestinations.map(
                      (PortfolioNavItem item) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: PortfolioNavigationTile(
                          item: item,
                          onTap: () => _openRoute(item.routeName),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    _ArchitectureFoundationNote(profile: profile),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OverviewCardsGrid extends StatelessWidget {
  const _OverviewCardsGrid({required this.profile});

  final StudentProfile profile;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool twoColumns = constraints.maxWidth >= 420;

        final Widget academicCard = _OverviewCard(
          icon: Icons.school_outlined,
          accentColor: AppColors.subtleTeal,
          accentBg: AppColors.tealSoft,
          label: 'Academic Program',
          headline: profile.degreeProgram,
          detail: profile.academicStatus,
        );

        final Widget trackCard = _OverviewCard(
          icon: Icons.workspaces_outline,
          accentColor: AppColors.midnightNavy,
          accentBg: AppColors.champagneMuted,
          label: 'Internship & Location',
          headline: profile.internshipTrack,
          detail: profile.location,
        );

        if (twoColumns) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(child: academicCard),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: trackCard),
              ],
            ),
          );
        }

        return Column(
          children: <Widget>[
            academicCard,
            const SizedBox(height: AppSpacing.md),
            trackCard,
          ],
        );
      },
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.icon,
    required this.accentColor,
    required this.accentBg,
    required this.label,
    required this.headline,
    required this.detail,
  });

  final IconData icon;
  final Color accentColor;
  final Color accentBg;
  final String label;
  final String headline;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accentBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            ),
            child: Icon(icon, size: 19, color: accentColor),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            label.toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: AppColors.textMuted,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            headline,
            softWrap: true,
            style: textTheme.titleSmall?.copyWith(
              color: AppColors.midnightNavy,
              height: 1.35,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            detail,
            softWrap: true,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _ArchitectureFoundationNote extends StatelessWidget {
  const _ArchitectureFoundationNote({required this.profile});

  final StudentProfile profile;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppSurfaceCard(
      backgroundColor: AppColors.softAlabaster,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(
            Icons.layers_outlined,
            size: 20,
            color: AppColors.subtleTeal,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  profile.internshipTrack,
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.midnightNavy,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'All portfolio sections are active. Update your profile, education, project, and contact records centrally in lib/data/ to reflect across every screen.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
