import 'package:flutter/material.dart';

class GenericLayout extends StatelessWidget {
  const GenericLayout({super.key, this.body, this.safeAreaBottom = true});

  final Widget? body;
  final bool safeAreaBottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(bottom: safeAreaBottom, child: body ?? Container()),
    );
  }
}
