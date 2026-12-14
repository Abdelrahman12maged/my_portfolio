import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../portfolio_home.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  bool _isAssetsLoaded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isAssetsLoaded) {
      _isAssetsLoaded = true;
      _loadAssets();
    }
  }

  Future<void> _loadAssets() async {
    // List of critical assets to precache
    final assets = [
      'assets/imageprofile.png',
      'assets/images/waslni/app-showcase-mockup.png',
      'assets/images/Testers/tester_exchange_showcase.png',
      'assets/images/Khadamaty_images/1.png',
      'assets/images/hcc_demo/1.png',
      'assets/images/Rozewailimages/unnamed.webp',
      'assets/images/fix_notify_images/1.png',
    ];

    try {
      await Future.wait(
        assets.map((asset) => precacheImage(AssetImage(asset), context)),
      );
    } catch (e) {
      debugPrint('Error precaching images: $e');
    }

    // Minimum loading time for smooth UX
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const PortfolioHome(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Clean Avatar
            ScaleTransition(
              scale: Tween<double>(begin: 0.96, end: 1.04).animate(_animation),
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.glassBorder, width: 1.5),
                  boxShadow: AppColors.primaryShadow,
                  image: const DecorationImage(
                    image: AssetImage('assets/imageprofile.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Loading Indicator
            SizedBox(
              width: 200,
              child: LinearProgressIndicator(
                backgroundColor: AppColors.surfaceLight,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Initializing Portfolio...',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
