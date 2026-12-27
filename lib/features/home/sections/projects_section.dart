import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/responsive_layout.dart';
import '../widgets/project_card.dart';

/// Comprehensive Projects showcase section with Flagship Spotlight
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  // Project data (index 0 = Flagship Spotlight; index 1..N = Secondary Grid)
  static const List<Map<String, dynamic>> projects = [
    {
      'title': 'Table Editor AI',
      'description':
          'Native Flutter AI spreadsheet & document studio featuring an interactive voice assistant, paper-to-table photo OCR (up to 4 photos), 1-tap Executive Dashboard PDF/Excel reports, 8 file converters, real-time Firestore cloud sync, AdMob monetization, and a hidden in-app Admin Console.',
      'technologies': [
        'Flutter',
        'Firebase',
        'Cloudflare Workers',
        'AI & Voice',
        'Bloc/Cubit',
      ],
      'coverImage': 'assets/images/table_editor/table_editor_showcase.png',
      'githubUrl':
          'https://play.google.com/store/apps/details?id=com.topedit.tableeditor',
      'category': 'Google Play · AI Studio',
    },
    {
      'title': 'Waslni',
      'description':
          'Smart ride-hailing and carpooling platform featuring dynamic fare bidding, 3D turn-by-turn navigation, sub-second GPS live tracking via Firestore, real-time in-app chat, and geofencing. Built with Clean Architecture & BLoC.',
      'technologies': [
        'Flutter',
        'Clean Architecture',
        'Bloc/Cubit',
        'Google Maps',
        'Firebase',
      ],
      'coverImage': 'assets/images/waslni/app-showcase-mockup.png',
      'githubUrl': 'https://github.com/Abdelrahman12maged/waslni_dev',
      'category': 'Flagship Transportation',
    },
    {
      'title': 'Tester Exchange',
      'description':
          'Platform helping Android & Flutter developers pass Google Play\'s 12-tester / 14-day closed testing requirement. Features 30s real usage verification, device-bound anti-cheat, auto seat replacement, and one-click Play Console summary.',
      'technologies': [
        'Flutter',
        'Firebase',
        'Bloc/Cubit',
        'Cloudflare Workers',
        'Clean Architecture',
      ],
      'coverImage': 'assets/images/Testers/tester_exchange_showcase.png',
      'githubUrl':
          'https://play.google.com/store/apps/details?id=com.testerexchange.app',
      'category': 'Google Play · DevTools',
    },
    {
      'title': 'Khadmaty',
      'description':
          'Full-stack marketplace connecting customers with verified local service providers. Clean Architecture with 3-layer separation, Repository Pattern, Dependency Injection using GetIt, and dual service types with Arabic/English localization.',
      'technologies': [
        'Flutter',
        'Firebase',
        'Bloc/Cubit',
        'GetIt',
        'Clean Architecture',
      ],
      'coverImage': 'assets/images/Khadamaty_images/1.png',
      'githubUrl': 'https://github.com/Abdelrahman12maged/khadamaty_app',
      'category': 'Marketplace & Services',
    },
    {
      'title': 'Hcc_Detector',
      'description':
          'AI-Powered HCC medical diagnosis application assisting physicians in detecting Hepatocellular Carcinoma. Trained on real CT scan images from Al-Rajhi Liver Hospital with a PyTorch deep learning backend.',
      'technologies': ['Flutter', 'PyTorch', 'AI/ML', 'Desktop'],
      'coverImage': 'assets/images/hcc_demo/1.png',
      'githubUrl': 'https://github.com/Abdelrahman12maged/hcc_detector',
      'category': 'Healthcare AI',
    },
    {
      'title': 'Rozewell Learning Center',
      'description':
          'Real-time student-teacher educational communication app serving 1,000+ active users. Features Firebase Cloud Messaging, multimedia support, and 10+ REST API integrations. 4.2+ star rating on Google Play.',
      'technologies': ['Flutter', 'Firebase', 'REST APIs', 'Bloc'],
      'coverImage': 'assets/images/Rozewailimages/unnamed.webp',
      'githubUrl':
          'https://play.google.com/store/apps/details?id=at.rozewail.rozewailapp',
      'category': 'EdTech (1000+ Users)',
    },
    {
      'title': 'Fix Notify OnePlus',
      'description':
          'Maintenance tracking application with custom Platform Channels for native SMS functionality. Built with Clean Architecture, BLoC, Firebase Auth & Firestore, and responsive Material 3 design.',
      'technologies': [
        'Flutter',
        'Platform Channels',
        'Firebase',
        'Clean Architecture',
      ],
      'coverImage': 'assets/images/fix_notify_images/1.png',
      'githubUrl':
          'https://github.com/Abdelrahman12maged/Fix_Notify_OnePlus_App',
      'category': 'Hardware & Native SMS',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveLayout.getResponsivePadding(context),
        vertical: AppSpacing.sectionVertical,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.maxContentWidth,
          ),
          child: Column(
            children: [
              // Section Header
              _buildSectionHeader(),

              const SizedBox(height: 50),

              // 1. Table Editor AI Spotlight Card (Flagship Highlight)
              const _TableEditorSpotlightCard(),

              const SizedBox(height: 60),

              // Subheader for more projects
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'More Notable Projects',
                  style: AppTextStyles.headlineSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 2. Secondary Projects Grid (Remaining 4 projects)
              ResponsiveLayout(
                builder: (context, deviceType) {
                  final isMobile = deviceType == DeviceType.mobile;
                  final crossAxisCount = isMobile ? 1 : 2;
                  final aspectRatio = isMobile ? 0.95 : 1.15;

                  // We showcase the other 4 projects in the grid
                  final otherProjects = projects.sublist(1);

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: AppSpacing.xl,
                      crossAxisSpacing: AppSpacing.xl,
                      childAspectRatio: aspectRatio,
                    ),
                    itemCount: otherProjects.length,
                    itemBuilder: (context, index) {
                      final project = otherProjects[index];
                      return ProjectCard(
                        title: project['title'] as String,
                        description: project['description'] as String,
                        technologies: List<String>.from(
                          project['technologies'] as List,
                        ),
                        coverImage: project['coverImage'] as String,
                        githubUrl: project['githubUrl'] as String?,
                        category: project['category'] as String?,
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.3),
            ),
          ),
          child: Text(
            'PORTFOLIO SHOWCASE',
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.primary,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Featured Works & Projects',
          style: AppTextStyles.displaySmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            'Production applications crafted with clean code, robust state management, and real-time backend integrations.',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

/// Dedicated Flagship Spotlight Card for Table Editor AI
class _TableEditorSpotlightCard extends StatefulWidget {
  const _TableEditorSpotlightCard();

  @override
  State<_TableEditorSpotlightCard> createState() =>
      _TableEditorSpotlightCardState();
}

class _TableEditorSpotlightCardState extends State<_TableEditorSpotlightCard> {
  bool _isHovered = false;

  Future<void> _openPlayStore() async {
    final uri = Uri.parse(
      'https://play.google.com/store/apps/details?id=com.topedit.tableeditor',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      builder: (context, deviceType) {
        final isDesktop = deviceType == DeviceType.desktop;

        return MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            transform: Matrix4.translationValues(
              0.0,
              _isHovered ? -4.0 : 0.0,
              0.0,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: _isHovered
                    ? AppColors.primary.withValues(alpha: 0.45)
                    : AppColors.glassBorder,
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: _isHovered ? 0.08 : 0.04),
                  blurRadius: _isHovered ? 28 : 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: EdgeInsets.all(isDesktop ? 36 : 24),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Text Info Column
                      Expanded(
                        flex: 6,
                        child: _buildDetailsColumn(context),
                      ),
                      const SizedBox(width: 40),
                      // Image Showcase Column
                      Expanded(
                        flex: 5,
                        child: _buildImagePreview(),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildImagePreview(),
                      const SizedBox(height: 28),
                      _buildDetailsColumn(context),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildDetailsColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Flagship Pill Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.2),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.stars_rounded, size: 15, color: AppColors.primary),
              SizedBox(width: 6),
              Text(
                'FEATURED FLAGSHIP AI STUDIO',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Title
        Text(
          'Table Editor AI — Smart Spreadsheet & Document Studio',
          style: AppTextStyles.headlineMedium.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 12),

        // Overview
        Text(
          'A production-grade native Flutter studio published on Google Play, combining a high-speed mobile spreadsheet engine, an interactive AI Voice Copilot, multi-photo OCR, 1-tap Executive Dashboard reports, and 8 file converters.',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
            height: 1.6,
          ),
        ),

        const SizedBox(height: 20),

        // 4 Key Highlight Bullets
        _buildHighlightItem(
          FontAwesomeIcons.wandMagicSparkles,
          'AI Assistant & Voice Copilot',
          'Create and edit tables via text, voice commands, or scanning up to 4 paper photos into structured spreadsheets.',
        ),
        const SizedBox(height: 10),
        _buildHighlightItem(
          FontAwesomeIcons.chartColumn,
          '1-Tap Executive Dashboard Reports',
          'Turn any table into an editable Free Page report with KPI cards, bar charts, and print-ready PDF/Excel export.',
        ),
        const SizedBox(height: 10),
        _buildHighlightItem(
          FontAwesomeIcons.fileExport,
          '8-in-1 File Conversion Hub',
          'Native Excel, CSV, PDF, and Image converters with isolate-backed parsing for massive multi-sheet workbooks.',
        ),
        const SizedBox(height: 10),
        _buildHighlightItem(
          FontAwesomeIcons.cloudArrowUp,
          'Cloud Sync, AdMob & Live Admin Console',
          'Offline-first Firestore sync, balanced AdMob monetization, and a hidden in-app Admin Console with real-time Remote Config.',
        ),

        const SizedBox(height: 24),

        // Tech chips
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            'Flutter 3.x',
            'Clean Architecture',
            'BLoC / Cubit',
            'Firebase Firestore',
            'Cloudflare Workers',
            'AI Vision & Voice',
            'Google AdMob',
            'PDF / Excel Engine',
          ].map((tech) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.glassBorder,
                ),
              ),
              child: Text(
                tech,
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 28),

        // Google Play CTA Button
        ElevatedButton.icon(
          onPressed: _openPlayStore,
          icon: const FaIcon(FontAwesomeIcons.googlePlay, size: 17),
          label: const Text('View Live on Google Play'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 0,
            textStyle: AppTextStyles.button.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHighlightItem(FaIconData icon, String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 2),
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: FaIcon(icon, size: 13, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              text: '$title — ',
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
              children: [
                TextSpan(
                  text: subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImagePreview() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.glassBorder,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/images/table_editor/table_editor_showcase.png',
        fit: BoxFit.contain,
      ),
    );
  }
}
