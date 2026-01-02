import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';

/// Rich text widget for styled text with multiple parts
class AppRichText extends StatelessWidget {
  final List<AppTextSpan> spans;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const AppRichText({
    super.key,
    required this.spans,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(children: spans.map((span) => span.toTextSpan()).toList()),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null),
    );
  }
}

/// Text span configuration for AppRichText
class AppTextSpan {
  final String text;
  final AppTextStyle? style;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontSize;
  final TextDecoration? decoration;
  final VoidCallback? onTap;

  const AppTextSpan({
    required this.text,
    this.style,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.decoration,
    this.onTap,
  });

  TextSpan toTextSpan() {
    TextStyle textStyle;

    if (style != null) {
      textStyle = _getTextStyleFromEnum(style!);
    } else {
      textStyle = const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.textPrimary,
      );
    }

    textStyle = textStyle.copyWith(
      color: color ?? textStyle.color,
      fontWeight: fontWeight ?? textStyle.fontWeight,
      fontSize: fontSize ?? textStyle.fontSize,
      decoration: decoration ?? textStyle.decoration,
    );

    return TextSpan(
      text: text,
      style: textStyle,
      recognizer: onTap != null
          ? (TapGestureRecognizer()..onTap = onTap)
          : null,
    );
  }

  TextStyle _getTextStyleFromEnum(AppTextStyle style) {
    switch (style) {
      case AppTextStyle.headlineLarge:
        return const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          height: 1.2,
        );
      case AppTextStyle.headlineMedium:
        return const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          height: 1.2,
        );
      case AppTextStyle.headlineSmall:
        return const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          height: 1.3,
        );
      case AppTextStyle.titleLarge:
        return const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.3,
        );
      case AppTextStyle.titleMedium:
        return const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.4,
        );
      case AppTextStyle.titleSmall:
        return const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.4,
        );
      case AppTextStyle.bodyLarge:
        return const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: AppColors.textPrimary,
          height: 1.5,
        );
      case AppTextStyle.bodyMedium:
        return const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.textPrimary,
          height: 1.5,
        );
      case AppTextStyle.bodySmall:
        return const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: AppColors.textSecondary,
          height: 1.5,
        );
      case AppTextStyle.labelLarge:
        return const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
          height: 1.4,
        );
      case AppTextStyle.labelMedium:
        return const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.textSecondary,
          height: 1.4,
        );
      case AppTextStyle.labelSmall:
        return const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppColors.textSecondary,
          height: 1.4,
        );
      case AppTextStyle.caption:
        return const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: AppColors.textSecondary,
          height: 1.4,
        );
      case AppTextStyle.overline:
        return const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppColors.textSecondary,
          height: 1.4,
          letterSpacing: 0.5,
        );
    }
  }
}
