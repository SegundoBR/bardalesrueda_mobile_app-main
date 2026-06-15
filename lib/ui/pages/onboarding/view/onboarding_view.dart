import 'package:flutter/material.dart';

import '../../../widgets/generic_layout.dart';
import '../widgets/onboarding_content.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(body: OnboardingContent());
  }
}
