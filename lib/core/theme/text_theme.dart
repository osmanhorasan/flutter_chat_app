import 'package:flutter/material.dart';
import 'color_constants.dart';

class AppTextTheme {
  static TextTheme get lightTextTheme {
    return const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: ColorConstants.textPrimary,
        letterSpacing: -0.5,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: ColorConstants.textPrimary,
        letterSpacing: -0.5,
      ),
      displaySmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: ColorConstants.textPrimary,
        letterSpacing: -0.25,
      ),
      headlineLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: ColorConstants.textPrimary,
        letterSpacing: -0.25,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: ColorConstants.textPrimary,
        letterSpacing: -0.15,
      ),
      headlineSmall: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: ColorConstants.textPrimary,
        letterSpacing: -0.15,
      ),
      titleLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: ColorConstants.textPrimary,
        letterSpacing: 0.15,
      ),
      titleMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: ColorConstants.textPrimary,
        letterSpacing: 0.15,
      ),
      titleSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ColorConstants.textPrimary,
        letterSpacing: 0.1,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: ColorConstants.textPrimary,
        letterSpacing: 0.5,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: ColorConstants.textPrimary,
        letterSpacing: 0.25,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: ColorConstants.textSecondary,
        letterSpacing: 0.4,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: ColorConstants.textPrimary,
        letterSpacing: 0.1,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ColorConstants.textPrimary,
        letterSpacing: 0.5,
      ),
      labelSmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: ColorConstants.textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }

  static TextTheme get darkTextTheme {
    return const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: -0.5,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: -0.5,
      ),
      displaySmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: -0.25,
      ),
      headlineLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: -0.25,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: -0.15,
      ),
      headlineSmall: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: -0.15,
      ),
      titleLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: 0.15,
      ),
      titleMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: 0.15,
      ),
      titleSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: 0.1,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: 0.5,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: 0.25,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: ColorConstants.darkTextSecondary,
        letterSpacing: 0.4,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: 0.1,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ColorConstants.darkTextPrimary,
        letterSpacing: 0.5,
      ),
      labelSmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: ColorConstants.darkTextSecondary,
        letterSpacing: 0.5,
      ),
    );
  }

  // Custom Text Styles
  static const TextStyle chatMessageStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: ColorConstants.textPrimary,
    letterSpacing: 0.2,
  );

  static const TextStyle chatTimestampStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: ColorConstants.textSecondary,
    letterSpacing: 0.3,
  );

  static const TextStyle chatUsernameStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: ColorConstants.textPrimary,
    letterSpacing: 0.1,
  );

  static const TextStyle chatPreviewStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: ColorConstants.textSecondary,
    letterSpacing: 0.2,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.5,
  );

  static const TextStyle inputLabelStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: ColorConstants.textPrimary,
    letterSpacing: 0.1,
  );

  static const TextStyle inputHintStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: ColorConstants.textHint,
    letterSpacing: 0.2,
  );

  static const TextStyle errorTextStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: ColorConstants.errorColor,
    letterSpacing: 0.2,
  );

  static const TextStyle successTextStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: ColorConstants.successColor,
    letterSpacing: 0.2,
  );

  static const TextStyle linkTextStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: ColorConstants.primaryColor,
    letterSpacing: 0.2,
    decoration: TextDecoration.underline,
  );

  static const TextStyle captionTextStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: ColorConstants.textSecondary,
    letterSpacing: 0.4,
  );

  static const TextStyle overlineTextStyle = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: ColorConstants.textSecondary,
    letterSpacing: 1.5,
  );

  // Dark Theme Custom Text Styles
  static const TextStyle darkChatMessageStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: ColorConstants.darkTextPrimary,
    letterSpacing: 0.2,
  );

  static const TextStyle darkChatTimestampStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: ColorConstants.darkTextSecondary,
    letterSpacing: 0.3,
  );

  static const TextStyle darkChatUsernameStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: ColorConstants.darkTextPrimary,
    letterSpacing: 0.1,
  );

  static const TextStyle darkChatPreviewStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: ColorConstants.darkTextSecondary,
    letterSpacing: 0.2,
  );

  static const TextStyle darkInputLabelStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: ColorConstants.darkTextPrimary,
    letterSpacing: 0.1,
  );

  static const TextStyle darkInputHintStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: ColorConstants.darkTextSecondary,
    letterSpacing: 0.2,
  );

  static const TextStyle darkLinkTextStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: ColorConstants.primaryColor,
    letterSpacing: 0.2,
    decoration: TextDecoration.underline,
  );

  static const TextStyle darkCaptionTextStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: ColorConstants.darkTextSecondary,
    letterSpacing: 0.4,
  );

  static const TextStyle darkOverlineTextStyle = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: ColorConstants.darkTextSecondary,
    letterSpacing: 1.5,
  );
}
