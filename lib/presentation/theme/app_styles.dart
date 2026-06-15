import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppStyles {
  final BuildContext context;

  AppStyles(this.context);

  double get width {
    double width = MediaQuery.of(context).size.width;
    if (width > 450) return 450;
    return width;
  }

  ThemeData get theme => Theme.of(context);
  TextTheme get textTheme => theme.textTheme;

  TextStyle get logo => textTheme.titleLarge!.copyWith(
    color: AppColors.primary,
    fontSize: width * 0.15,
  );

  TextStyle get bodySmall => textTheme.bodySmall!.copyWith(
    fontSize: width * 0.032,
    fontWeight: FontWeight.w300,
  );

  TextStyle get bodySmall2 => textTheme.bodySmall!.copyWith(
    fontSize: width * 0.028,
    fontWeight: FontWeight.w300,
  );

  TextStyle get bodyMedium => textTheme.bodyMedium!.copyWith(
    fontSize: width * 0.035,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  TextStyle get bodyLarge => textTheme.bodyLarge!.copyWith(
    fontSize: width * 0.04,
    fontWeight: FontWeight.bold,
  );

  TextStyle get titleMedium => textTheme.titleMedium!.copyWith(
    fontSize: width * 0.06,
    fontWeight: FontWeight.w800,
  );

  TextStyle get titleSmall => textTheme.titleSmall!.copyWith(
    fontSize: width * 0.05,
    fontWeight: FontWeight.w800,
  );

  TextStyle get titleLarge => textTheme.titleMedium!.copyWith(
    fontSize: width * 0.075,
    fontWeight: FontWeight.w800,
  );

  TextStyle get hint =>
      textTheme.bodyMedium!.copyWith(color: AppColors.textHint);

  TextStyle get titleWidget => textTheme.titleMedium!.copyWith(
    fontSize: width * 0.055,
    fontWeight: FontWeight.w800,
  );

  TextStyle get inputs => textTheme.bodyMedium!;

  TextStyle get button =>
      textTheme.bodyLarge!.copyWith(fontSize: 15, fontWeight: FontWeight.w600);

  TextStyle get appBar =>
      titleSmall.copyWith(fontSize: width * 0.045, fontWeight: FontWeight.w600);

  TextStyle get bottomModal => titleMedium.copyWith(fontSize: 20);

  TextStyle get title => bodyLarge.copyWith(fontSize: width * 0.039);

  TextStyle get label => bodyLarge.copyWith(
    fontSize: width * 0.034,
    color: AppColors.textSecondary,
  );

  TextStyle get label2 => bodyLarge.copyWith(fontWeight: FontWeight.bold);

  TextStyle get heroTitle => textTheme.titleLarge!.copyWith(
    fontSize: width * 0.088,
    fontWeight: FontWeight.w800,
    color: AppColors.white,
    height: 1.05,
  );

  TextStyle get heroBody => textTheme.bodyLarge!.copyWith(
    fontSize: width * 0.047,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
    height: 1.2,
  );

  TextStyle get diagnosticTitle => textTheme.titleLarge!.copyWith(
    fontSize: width * 0.066,
    fontWeight: FontWeight.w800,
    color: AppColors.diagnosticTitle,
    height: 1.15,
  );

  TextStyle get diagnosticBody => textTheme.bodyMedium!.copyWith(
    fontSize: width * 0.034,
    fontWeight: FontWeight.w500,
    color: AppColors.diagnosticBody,
    height: 1.18,
  );
}

extension AppStylesContext on BuildContext {
  AppStyles get styles => AppStyles(this);
}
