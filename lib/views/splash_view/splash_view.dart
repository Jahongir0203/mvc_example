import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:mvc_example/constants/app_locale_keys.dart';
import 'package:mvc_example/extensions/theme_extensions.dart';
import 'package:mvc_example/widgets/app_icons.dart';
import 'package:widget_and_text_animator/widget_and_text_animator.dart';

@RoutePage()
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: Center(
        child: Column(
          spacing: 15,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppIcons.splash.copyWith(height: 120),
            TextAnimator(
              AppLocaleKeys.appName,
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: colors.onSurface,
              ),
              atRestEffect: WidgetRestingEffects.wave(),
            ),
          ],
        ),
      ),
    );
  }
}
