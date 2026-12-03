import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import '../view_models/about_view_model.dart';
import '../widgets/common_app_bar.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const routeName = '/my/about';

  @override
  Widget build(BuildContext context) {
    final version = context.watch<AboutViewModel>().version;
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: CommonAppBar(
        title: '앱 정보',
        centerTitle: true,
        onBack: () => context.pop(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.x3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.x4),
              Center(
                child: Image.asset(
                  'assets/logos/movielog_logo.png',
                  width: 128,
                  height: 128,
                  semanticLabel: 'MovieLog 로고',
                ),
              ),
              const SizedBox(height: AppSpacing.x2),
              Text(
                'MovieLog',
                textAlign: TextAlign.center,
                style: AppTextStyles.titleLargeBold,
              ),
              const SizedBox(height: AppSpacing.x1),
              Text(
                '버전 $version',
                key: const Key('app-version'),
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMediumRegular,
              ),
              const SizedBox(height: AppSpacing.x6),
              Container(
                padding: const EdgeInsets.all(AppSpacing.x3),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('영화 정보 출처', style: AppTextStyles.titleMediumSemiBold),
                    const SizedBox(height: AppSpacing.x3),
                    SvgPicture.asset(
                      'assets/logos/tmdb_logo.svg',
                      width: 184,
                      semanticsLabel: 'TMDB 로고',
                    ),
                    const SizedBox(height: AppSpacing.x3),
                    Text(
                      'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                      style: AppTextStyles.bodyMediumRegular,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
