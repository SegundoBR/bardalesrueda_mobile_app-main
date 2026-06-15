import 'package:flutter/material.dart';
import 'package:mobile_app/ui/widgets/generic_layout.dart';

import '../widgets/home_content.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(body: HomeContent());
  }
}
