import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

@RoutePage(name: "OnboardingViewRoute")
class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("onboarding")));
  }
}
