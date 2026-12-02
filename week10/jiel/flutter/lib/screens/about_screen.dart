import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_style.dart';
import '../view_models/about_view_model.dart';

/// 10주차: 앱 정보 화면(/my/about). MovieLog 버전과 TMDB 출처를 보여 준다.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const routePath = '/my/about';

  @override
  Widget build(BuildContext context) {
    final versionLabel = context.watch<AboutViewModel>().versionLabel;

    return Scaffold(
      backgroundColor: AppColors.surfaceBase,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceBase,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: const Text('앱 정보'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 48),
          Center(
            child: Image.asset('assets/logos/movielog_logo.png', width: 84),
          ),
          const SizedBox(height: 32),
          Text(
            'MovieLog',
            textAlign: TextAlign.center,
            style: AppTextStyle.titleLarge.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 12),
          Text(
            '버전 $versionLabel',
            textAlign: TextAlign.center,
            style: AppTextStyle.bodyMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 36),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceLow,
              border: Border.all(color: AppColors.primary200),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '영화 정보 · TMDB',
                  style: AppTextStyle.titleMedium.copyWith(
                    color: AppColors.primary500,
                  ),
                ),
                const SizedBox(height: 12),
                // TMDB 로고는 색상·비율을 바꾸지 않고, MovieLog 로고보다 크게 보이지 않게 둔다.
                Image.asset('assets/logos/tmdb_logo.png', width: 80),
                const SizedBox(height: 16),
                Text(
                  'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                  style: AppTextStyle.bodyMedium.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 10),
                SelectableText(
                  'https://www.themoviedb.org',
                  style: AppTextStyle.labelMedium.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text(
            '오픈소스 라이선스',
            style: AppTextStyle.titleMedium.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 16),
          Text(
            'Manrope · Material Symbols',
            style: AppTextStyle.bodyMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => showLicensePage(
                context: context,
                applicationName: 'MovieLog',
              ),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary500,
              ),
              child: const Text('Flutter/패키지 라이선스 보기'),
            ),
          ),
        ],
      ),
    );
  }
}
