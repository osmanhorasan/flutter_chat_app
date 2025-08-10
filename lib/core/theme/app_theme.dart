import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'color_constants.dart';
import 'text_theme.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: lightColorScheme,
      textTheme: AppTextTheme.lightTextTheme,
      primarySwatch: ColorConstants.primarySwatch,
      primaryColor: ColorConstants.primaryColor,
      scaffoldBackgroundColor: ColorConstants.backgroundColor,
      cardColor: ColorConstants.cardColor,
      appBarTheme: _lightAppBarTheme,
      elevatedButtonTheme: _lightElevatedButtonTheme,
      outlinedButtonTheme: _lightOutlinedButtonTheme,
      textButtonTheme: _lightTextButtonTheme,
      inputDecorationTheme: _lightInputDecorationTheme,
      cardTheme: _lightCardTheme,
      bottomNavigationBarTheme: _lightBottomNavigationBarTheme,
      floatingActionButtonTheme: _lightFloatingActionButtonTheme,
      dividerTheme: _lightDividerTheme,
      iconTheme: _lightIconTheme,
      chipTheme: _lightChipTheme,
      switchTheme: _lightSwitchTheme,
      checkboxTheme: _lightCheckboxTheme,
      radioTheme: _lightRadioTheme,
      sliderTheme: _lightSliderTheme,
      progressIndicatorTheme: _lightProgressIndicatorTheme,
      snackBarTheme: _lightSnackBarTheme,
      dialogTheme: _lightDialogTheme,
      bottomSheetTheme: _lightBottomSheetTheme,
      tabBarTheme: _lightTabBarTheme,
      dataTableTheme: _lightDataTableTheme,
      tooltipTheme: _lightTooltipTheme,
      popupMenuTheme: _lightPopupMenuTheme,
      listTileTheme: _lightListTileTheme,
      expansionTileTheme: _lightExpansionTileTheme,
      timePickerTheme: _lightTimePickerTheme,
      datePickerTheme: _lightDatePickerTheme,

    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: darkColorScheme,
      textTheme: AppTextTheme.darkTextTheme,
      primarySwatch: ColorConstants.primarySwatch,
      primaryColor: ColorConstants.primaryColor,
      scaffoldBackgroundColor: ColorConstants.darkBackgroundColor,
      cardColor: ColorConstants.darkCardColor,
      appBarTheme: _darkAppBarTheme,
      elevatedButtonTheme: _darkElevatedButtonTheme,
      outlinedButtonTheme: _darkOutlinedButtonTheme,
      textButtonTheme: _darkTextButtonTheme,
      inputDecorationTheme: _darkInputDecorationTheme,
      cardTheme: _darkCardTheme,
      bottomNavigationBarTheme: _darkBottomNavigationBarTheme,
      floatingActionButtonTheme: _darkFloatingActionButtonTheme,
      dividerTheme: _darkDividerTheme,
      iconTheme: _darkIconTheme,
      chipTheme: _darkChipTheme,
      switchTheme: _darkSwitchTheme,
      checkboxTheme: _darkCheckboxTheme,
      radioTheme: _darkRadioTheme,
      sliderTheme: _darkSliderTheme,
      progressIndicatorTheme: _darkProgressIndicatorTheme,
      snackBarTheme: _darkSnackBarTheme,
      dialogTheme: _darkDialogTheme,
      bottomSheetTheme: _darkBottomSheetTheme,
      tabBarTheme: _darkTabBarTheme,
      dataTableTheme: _darkDataTableTheme,
      tooltipTheme: _darkTooltipTheme,
      popupMenuTheme: _darkPopupMenuTheme,
      listTileTheme: _darkListTileTheme,
      expansionTileTheme: _darkExpansionTileTheme,
      timePickerTheme: _darkTimePickerTheme,
      datePickerTheme: _darkDatePickerTheme,

    );
  }

  // Light Color Scheme
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: ColorConstants.primaryColor,
    onPrimary: Colors.white,
    secondary: ColorConstants.secondaryColor,
    onSecondary: Colors.black,
    error: ColorConstants.errorColor,
    onError: Colors.white,
    background: ColorConstants.backgroundColor,
    onBackground: ColorConstants.textPrimary,
    surface: ColorConstants.surfaceColor,
    onSurface: ColorConstants.textPrimary,
    surfaceVariant: ColorConstants.cardColor,
    onSurfaceVariant: ColorConstants.textSecondary,
    outline: ColorConstants.borderColor,
    outlineVariant: ColorConstants.dividerColor,
    shadow: ColorConstants.shadowColor,
    scrim: ColorConstants.overlayColor,
    inverseSurface: ColorConstants.darkBackgroundColor,
    onInverseSurface: ColorConstants.darkTextPrimary,
    inversePrimary: ColorConstants.primaryLightColor,
    surfaceTint: ColorConstants.primaryColor,
  );

  // Dark Color Scheme
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: ColorConstants.primaryColor,
    onPrimary: Colors.white,
    secondary: ColorConstants.secondaryColor,
    onSecondary: Colors.black,
    error: ColorConstants.errorColor,
    onError: Colors.white,
    background: ColorConstants.darkBackgroundColor,
    onBackground: ColorConstants.darkTextPrimary,
    surface: ColorConstants.darkSurfaceColor,
    onSurface: ColorConstants.darkTextPrimary,
    surfaceVariant: ColorConstants.darkCardColor,
    onSurfaceVariant: ColorConstants.darkTextSecondary,
    outline: ColorConstants.darkBorderColor,
    outlineVariant: ColorConstants.darkBorderColor,
    shadow: ColorConstants.shadowColor,
    scrim: ColorConstants.overlayColor,
    inverseSurface: ColorConstants.backgroundColor,
    onInverseSurface: ColorConstants.textPrimary,
    inversePrimary: ColorConstants.primaryLightColor,
    surfaceTint: ColorConstants.primaryColor,
  );

  // Light Theme Components
  static AppBarTheme get _lightAppBarTheme => const AppBarTheme(
    backgroundColor: ColorConstants.surfaceColor,
    foregroundColor: ColorConstants.textPrimary,
    elevation: 0,
    centerTitle: true,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
  );

  static ElevatedButtonThemeData get _lightElevatedButtonTheme => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: ColorConstants.primaryColor,
      foregroundColor: Colors.white,
      elevation: 2,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );

  static OutlinedButtonThemeData get _lightOutlinedButtonTheme => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: ColorConstants.primaryColor,
      side: const BorderSide(color: ColorConstants.primaryColor),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );

  static TextButtonThemeData get _lightTextButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: ColorConstants.primaryColor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
  );

  static InputDecorationTheme get _lightInputDecorationTheme => InputDecorationTheme(
    filled: true,
    fillColor: ColorConstants.surfaceColor,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: ColorConstants.borderColor),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: ColorConstants.borderColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: ColorConstants.primaryColor, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: ColorConstants.errorColor),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  );

  static CardThemeData get _lightCardTheme => CardThemeData(
    color: ColorConstants.cardColor,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.all(8),
  );

  static BottomNavigationBarThemeData get _lightBottomNavigationBarTheme => const BottomNavigationBarThemeData(
    backgroundColor: ColorConstants.surfaceColor,
    selectedItemColor: ColorConstants.primaryColor,
    unselectedItemColor: ColorConstants.textSecondary,
    type: BottomNavigationBarType.fixed,
    elevation: 8,
  );

  static FloatingActionButtonThemeData get _lightFloatingActionButtonTheme => const FloatingActionButtonThemeData(
    backgroundColor: ColorConstants.primaryColor,
    foregroundColor: Colors.white,
    elevation: 6,
  );

  static DividerThemeData get _lightDividerTheme => const DividerThemeData(
    color: ColorConstants.dividerColor,
    thickness: 1,
    space: 1,
  );

  static IconThemeData get _lightIconTheme => const IconThemeData(
    color: ColorConstants.textSecondary,
    size: 24,
  );

  static ChipThemeData get _lightChipTheme => ChipThemeData(
    backgroundColor: ColorConstants.surfaceColor,
    selectedColor: ColorConstants.primaryColor,
    disabledColor: ColorConstants.textDisabled,
    labelStyle: const TextStyle(color: ColorConstants.textPrimary),
    secondaryLabelStyle: const TextStyle(color: Colors.white),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  static SwitchThemeData get _lightSwitchTheme => SwitchThemeData(
    thumbColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return Colors.white;
      }
      return ColorConstants.textSecondary;
    }),
    trackColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return ColorConstants.primaryColor;
      }
      return ColorConstants.textDisabled;
    }),
  );

  static CheckboxThemeData get _lightCheckboxTheme => CheckboxThemeData(
    fillColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return ColorConstants.primaryColor;
      }
      return Colors.transparent;
    }),
    checkColor: MaterialStateProperty.all(Colors.white),
    side: const BorderSide(color: ColorConstants.borderColor),
  );

  static RadioThemeData get _lightRadioTheme => RadioThemeData(
    fillColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return ColorConstants.primaryColor;
      }
      return ColorConstants.textSecondary;
    }),
  );

  static SliderThemeData get _lightSliderTheme => SliderThemeData(
    activeTrackColor: ColorConstants.primaryColor,
    inactiveTrackColor: ColorConstants.textDisabled,
    thumbColor: ColorConstants.primaryColor,
    overlayColor: ColorConstants.primaryColor.withOpacity(0.2),
  );

  static ProgressIndicatorThemeData get _lightProgressIndicatorTheme => const ProgressIndicatorThemeData(
    color: ColorConstants.primaryColor,
    linearTrackColor: ColorConstants.textDisabled,
  );

  static SnackBarThemeData get _lightSnackBarTheme => SnackBarThemeData(
    backgroundColor: ColorConstants.textPrimary,
    contentTextStyle: const TextStyle(color: Colors.white),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    behavior: SnackBarBehavior.floating,
  );

  static DialogThemeData get _lightDialogTheme => DialogThemeData(
    backgroundColor: ColorConstants.surfaceColor,
    elevation: 8,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  static BottomSheetThemeData get _lightBottomSheetTheme => BottomSheetThemeData(
    backgroundColor: ColorConstants.surfaceColor,
    elevation: 8,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
  );

  static TabBarThemeData get _lightTabBarTheme => const TabBarThemeData(
    labelColor: ColorConstants.primaryColor,
    unselectedLabelColor: ColorConstants.textSecondary,
    indicatorColor: ColorConstants.primaryColor,
  );

  static DataTableThemeData get _lightDataTableTheme => const DataTableThemeData(
    headingTextStyle: TextStyle(
      color: ColorConstants.textPrimary,
      fontWeight: FontWeight.bold,
    ),
    dataTextStyle: TextStyle(color: ColorConstants.textPrimary),
  );

  static TooltipThemeData get _lightTooltipTheme => TooltipThemeData(
    decoration: BoxDecoration(
      color: ColorConstants.textPrimary,
      borderRadius: BorderRadius.circular(8),
    ),
    textStyle: const TextStyle(color: Colors.white),
  );

  static PopupMenuThemeData get _lightPopupMenuTheme => PopupMenuThemeData(
    color: ColorConstants.surfaceColor,
    elevation: 8,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  );

  static ListTileThemeData get _lightListTileTheme => const ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    titleTextStyle: TextStyle(color: ColorConstants.textPrimary),
    subtitleTextStyle: TextStyle(color: ColorConstants.textSecondary),
  );

  static ExpansionTileThemeData get _lightExpansionTileTheme => const ExpansionTileThemeData(
    backgroundColor: ColorConstants.surfaceColor,
    collapsedBackgroundColor: ColorConstants.surfaceColor,
    textColor: ColorConstants.textPrimary,
    iconColor: ColorConstants.textSecondary,
  );

  static TimePickerThemeData get _lightTimePickerTheme => const TimePickerThemeData(
    backgroundColor: ColorConstants.surfaceColor,
    hourMinuteTextColor: ColorConstants.textPrimary,
    hourMinuteColor: ColorConstants.surfaceColor,
    dayPeriodTextColor: ColorConstants.textPrimary,
    dayPeriodColor: ColorConstants.surfaceColor,
    dialHandColor: ColorConstants.primaryColor,
    dialBackgroundColor: ColorConstants.surfaceColor,
    dialTextColor: ColorConstants.textPrimary,
    entryModeIconColor: ColorConstants.textSecondary,
  );

  static DatePickerThemeData get _lightDatePickerTheme => DatePickerThemeData(
    backgroundColor: ColorConstants.surfaceColor,
    headerBackgroundColor: ColorConstants.primaryColor,
    headerForegroundColor: Colors.white,
    dayForegroundColor: MaterialStateProperty.all(ColorConstants.textPrimary),
    dayBackgroundColor: MaterialStateProperty.all(ColorConstants.surfaceColor),
    todayForegroundColor: MaterialStateProperty.all(ColorConstants.primaryColor),
    todayBackgroundColor: MaterialStateProperty.all(ColorConstants.surfaceColor),
    yearForegroundColor: MaterialStateProperty.all(ColorConstants.textPrimary),
    yearBackgroundColor: MaterialStateProperty.all(ColorConstants.surfaceColor),
  );

  static SystemUiOverlayStyle get _lightSystemOverlayStyle => const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: ColorConstants.surfaceColor,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  // Dark Theme Components
  static AppBarTheme get _darkAppBarTheme => const AppBarTheme(
    backgroundColor: ColorConstants.darkSurfaceColor,
    foregroundColor: ColorConstants.darkTextPrimary,
    elevation: 0,
    centerTitle: true,
    systemOverlayStyle: SystemUiOverlayStyle.light,
  );

  static ElevatedButtonThemeData get _darkElevatedButtonTheme => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: ColorConstants.primaryColor,
      foregroundColor: Colors.white,
      elevation: 2,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );

  static OutlinedButtonThemeData get _darkOutlinedButtonTheme => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: ColorConstants.primaryColor,
      side: const BorderSide(color: ColorConstants.primaryColor),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );

  static TextButtonThemeData get _darkTextButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: ColorConstants.primaryColor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
  );

  static InputDecorationTheme get _darkInputDecorationTheme => InputDecorationTheme(
    filled: true,
    fillColor: ColorConstants.darkSurfaceColor,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: ColorConstants.darkBorderColor),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: ColorConstants.darkBorderColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: ColorConstants.primaryColor, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: ColorConstants.errorColor),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  );

  static CardThemeData get _darkCardTheme => CardThemeData(
    color: ColorConstants.darkCardColor,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.all(8),
  );

  static BottomNavigationBarThemeData get _darkBottomNavigationBarTheme => const BottomNavigationBarThemeData(
    backgroundColor: ColorConstants.darkSurfaceColor,
    selectedItemColor: ColorConstants.primaryColor,
    unselectedItemColor: ColorConstants.darkTextSecondary,
    type: BottomNavigationBarType.fixed,
    elevation: 8,
  );

  static FloatingActionButtonThemeData get _darkFloatingActionButtonTheme => const FloatingActionButtonThemeData(
    backgroundColor: ColorConstants.primaryColor,
    foregroundColor: Colors.white,
    elevation: 6,
  );

  static DividerThemeData get _darkDividerTheme => const DividerThemeData(
    color: ColorConstants.darkBorderColor,
    thickness: 1,
    space: 1,
  );

  static IconThemeData get _darkIconTheme => const IconThemeData(
    color: ColorConstants.darkTextSecondary,
    size: 24,
  );

  static ChipThemeData get _darkChipTheme => ChipThemeData(
    backgroundColor: ColorConstants.darkSurfaceColor,
    selectedColor: ColorConstants.primaryColor,
    disabledColor: ColorConstants.darkTextSecondary,
    labelStyle: const TextStyle(color: ColorConstants.darkTextPrimary),
    secondaryLabelStyle: const TextStyle(color: Colors.white),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  static SwitchThemeData get _darkSwitchTheme => SwitchThemeData(
    thumbColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return Colors.white;
      }
      return ColorConstants.darkTextSecondary;
    }),
    trackColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return ColorConstants.primaryColor;
      }
      return ColorConstants.darkTextSecondary;
    }),
  );

  static CheckboxThemeData get _darkCheckboxTheme => CheckboxThemeData(
    fillColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return ColorConstants.primaryColor;
      }
      return Colors.transparent;
    }),
    checkColor: MaterialStateProperty.all(Colors.white),
    side: const BorderSide(color: ColorConstants.darkBorderColor),
  );

  static RadioThemeData get _darkRadioTheme => RadioThemeData(
    fillColor: MaterialStateProperty.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return ColorConstants.primaryColor;
      }
      return ColorConstants.darkTextSecondary;
    }),
  );

  static SliderThemeData get _darkSliderTheme => SliderThemeData(
    activeTrackColor: ColorConstants.primaryColor,
    inactiveTrackColor: ColorConstants.darkTextSecondary,
    thumbColor: ColorConstants.primaryColor,
    overlayColor: ColorConstants.primaryColor.withOpacity(0.2),
  );

  static ProgressIndicatorThemeData get _darkProgressIndicatorTheme => const ProgressIndicatorThemeData(
    color: ColorConstants.primaryColor,
    linearTrackColor: ColorConstants.darkTextSecondary,
  );

  static SnackBarThemeData get _darkSnackBarTheme => SnackBarThemeData(
    backgroundColor: ColorConstants.darkTextPrimary,
    contentTextStyle: const TextStyle(color: Colors.white),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    behavior: SnackBarBehavior.floating,
  );

  static DialogThemeData get _darkDialogTheme => DialogThemeData(
    backgroundColor: ColorConstants.darkSurfaceColor,
    elevation: 8,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  static BottomSheetThemeData get _darkBottomSheetTheme => BottomSheetThemeData(
    backgroundColor: ColorConstants.darkSurfaceColor,
    elevation: 8,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
  );

  static TabBarThemeData get _darkTabBarTheme => const TabBarThemeData(
    labelColor: ColorConstants.primaryColor,
    unselectedLabelColor: ColorConstants.darkTextSecondary,
    indicatorColor: ColorConstants.primaryColor,
  );

  static DataTableThemeData get _darkDataTableTheme => const DataTableThemeData(
    headingTextStyle: TextStyle(
      color: ColorConstants.darkTextPrimary,
      fontWeight: FontWeight.bold,
    ),
    dataTextStyle: TextStyle(color: ColorConstants.darkTextPrimary),
  );

  static TooltipThemeData get _darkTooltipTheme => TooltipThemeData(
    decoration: BoxDecoration(
      color: ColorConstants.darkTextPrimary,
      borderRadius: BorderRadius.circular(8),
    ),
    textStyle: const TextStyle(color: Colors.white),
  );

  static PopupMenuThemeData get _darkPopupMenuTheme => PopupMenuThemeData(
    color: ColorConstants.darkSurfaceColor,
    elevation: 8,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  );

  static ListTileThemeData get _darkListTileTheme => const ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    titleTextStyle: TextStyle(color: ColorConstants.darkTextPrimary),
    subtitleTextStyle: TextStyle(color: ColorConstants.darkTextSecondary),
  );

  static ExpansionTileThemeData get _darkExpansionTileTheme => const ExpansionTileThemeData(
    backgroundColor: ColorConstants.darkSurfaceColor,
    collapsedBackgroundColor: ColorConstants.darkSurfaceColor,
    textColor: ColorConstants.darkTextPrimary,
    iconColor: ColorConstants.darkTextSecondary,
  );

  static TimePickerThemeData get _darkTimePickerTheme => const TimePickerThemeData(
    backgroundColor: ColorConstants.darkSurfaceColor,
    hourMinuteTextColor: ColorConstants.darkTextPrimary,
    hourMinuteColor: ColorConstants.darkSurfaceColor,
    dayPeriodTextColor: ColorConstants.darkTextPrimary,
    dayPeriodColor: ColorConstants.darkSurfaceColor,
    dialHandColor: ColorConstants.primaryColor,
    dialBackgroundColor: ColorConstants.darkSurfaceColor,
    dialTextColor: ColorConstants.darkTextPrimary,
    entryModeIconColor: ColorConstants.darkTextSecondary,
  );

  static DatePickerThemeData get _darkDatePickerTheme => DatePickerThemeData(
    backgroundColor: ColorConstants.darkSurfaceColor,
    headerBackgroundColor: ColorConstants.primaryColor,
    headerForegroundColor: Colors.white,
    dayForegroundColor: MaterialStateProperty.all(ColorConstants.darkTextPrimary),
    dayBackgroundColor: MaterialStateProperty.all(ColorConstants.darkSurfaceColor),
    todayForegroundColor: MaterialStateProperty.all(ColorConstants.primaryColor),
    todayBackgroundColor: MaterialStateProperty.all(ColorConstants.darkSurfaceColor),
    yearForegroundColor: MaterialStateProperty.all(ColorConstants.darkTextPrimary),
    yearBackgroundColor: MaterialStateProperty.all(ColorConstants.darkSurfaceColor),
  );

  static SystemUiOverlayStyle get _darkSystemOverlayStyle => const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: ColorConstants.darkSurfaceColor,
    systemNavigationBarIconBrightness: Brightness.light,
  );
}
