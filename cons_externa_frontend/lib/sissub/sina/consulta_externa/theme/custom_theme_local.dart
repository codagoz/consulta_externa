import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

mixin CustomThemeLocal {
  static const MaterialColor neutralColors = MaterialColor(
    0xFF71717A,
    <int, Color>{
      50: Color(0xFFFAFAFA),
      100: Color(0xFFF4F4F5),
      200: Color(0xFFE4E4E7),
      300: Color(0xFFD4D4D8),
      400: Color(0xFFA1A1AA),
      500: Color(0xFF71717A),
      600: Color(0xFF52525B),
      700: Color(0xFF3F3F46),
      800: Color(0xFF27272A),
      900: Color(0xFF18181B),
    },
  );
  static const MaterialColor primaryColors = MaterialColor(
    0xFF233C7D,
    <int, Color>{
      50: Color(0xFFE5E8EF),
      100: Color(0xFFBDC5D8),
      200: Color(0xFF919EBE),
      300: Color(0xFF6577A4),
      400: Color(0xFF445991),
      500: Color(0xFF233C7D),
      600: Color(0xFF1F3675),
      700: Color(0xFF1A2E6A),
      800: Color(0xFF152760),
      900: Color(0xFF0C1A4D),
    },
  );
  static const MaterialColor secondaryColors = MaterialColor(
    0xFF166D71,
    <int, Color>{
      50: Color(0xFFE3EDEE),
      100: Color(0xFFB9D3D4),
      200: Color(0xFF8BB6B8),
      300: Color(0xFF5C999C),
      400: Color(0xFF398386),
      500: Color(0xFF166D71),
      600: Color(0xFF136569),
      700: Color(0xFF105A5E),
      800: Color(0xFF0C5054),
      900: Color(0xFF063E42),
    },
  );

  static const MaterialColor complementary = MaterialColor(
    0xFF66AD5E,
    <int, Color>{
      50: Color(0xFFDCEDD8),
      100: Color(0xFFC4E0C0),
      200: Color(0xFFADD3A7),
      300: Color(0xFF95C78F),
      400: Color(0xFF7EBA76),
      500: Color(0xFF66AD5E),
      600: Color(0xFF53914D),
      700: Color(0xFF40743C),
      800: Color(0xFF2C582A),
      900: Color(0xFF193B19),
    },
  );

  static const MaterialColor accent = MaterialColor(
    0xFFE81F27,
    <int, Color>{
      50: Color(0xFFFFF0ED),
      100: Color(0xFFFFCAC4),
      200: Color(0xFFFFA29C),
      300: Color(0xFFFF7773),
      400: Color(0xFFF54747),
      500: Color(0xFFE81F27),
      600: Color(0xFFC2101B),
      700: Color(0xFF9C0514),
      800: Color(0xFF750010),
      900: Color(0xFF4F000D),
    },
  );

  static const double tabletBreakpoint = 1280;

  static final ThemeData theme1 = ThemeData(
      useMaterial3: true,
      //fontFamily: GoogleFonts.openSans().fontFamily,
      dividerColor: const Color(0xffb9c5db),
      dividerTheme: const DividerThemeData(thickness: 1, color: primaryColors),
      bottomSheetTheme: const BottomSheetThemeData(
          //backgroundColor: primaryColors.shade50,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
        top: Radius.circular(12),
      ))),
      snackBarTheme: const SnackBarThemeData(
          backgroundColor: Colors.transparent, elevation: 0),
      splashColor: primaryColors.shade400,
      highlightColor: primaryColors.shade200,
      scaffoldBackgroundColor: neutralColors.shade50,
      dialogTheme:
          DialogTheme(titleTextStyle: TextStyle(color: neutralColors.shade200)),
      appBarTheme:
          const AppBarTheme(systemOverlayStyle: SystemUiOverlayStyle.dark),
      colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: primaryColors,
          onPrimary: Colors.white,
          secondary: secondaryColors,
          onSecondary: Colors.white,
          error: const Color(0xffB20D0E),
          onError: Colors.white,
          surface: Colors.white,
          onSurface: neutralColors.shade700,
          surfaceTint: neutralColors.shade500),
      textTheme: TextTheme(
          displayLarge: TextStyle(
            color: primaryColors.shade900,
            fontSize: 45,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.normal,
            letterSpacing: -1.125,
          ),
          displayMedium: TextStyle(
            color: primaryColors.shade900,
            fontSize: 36,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.9,
          ),
          displaySmall: TextStyle(
            color: primaryColors.shade900,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.7,
          ),
          headlineLarge: TextStyle(
            color: neutralColors.shade900,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.55,
          ),
          headlineMedium: TextStyle(
            color: primaryColors.shade900,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.45,
          ),
          titleLarge: TextStyle(
            color: neutralColors.shade50,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.45,
          ),
          headlineSmall: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.4,
          ),
          titleMedium: TextStyle(
            color: neutralColors.shade800,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.4,
          ),
          bodyMedium: TextStyle(
            color: neutralColors.shade800,
            fontSize: 18,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.45,
          ),
          bodySmall: TextStyle(
            color: neutralColors.shade600,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.4,
          ),
          labelLarge: const TextStyle(
            color: neutralColors,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.4,
          ),
          titleSmall: TextStyle(
            color: primaryColors.shade900,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.35,
          ),
          labelMedium: const TextStyle(
            color: neutralColors,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.normal,
            letterSpacing: -0.35,
          ),
          labelSmall: const TextStyle(
            color: neutralColors,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.normal,
          )),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                    color: CustomThemeLocal.neutralColors.shade300, width: 2),
                borderRadius: BorderRadius.circular(10), // <-- Radius
              ))),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: primaryColors,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white),
              shadowColor: CustomThemeLocal.neutralColors.shade50,
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10), // <-- Radius
              ),
              padding: const EdgeInsets.all(16))),
      tabBarTheme: TabBarTheme(
          indicator: BoxDecoration(
            color: CustomThemeLocal.primaryColors.shade300,
            borderRadius: BorderRadius.circular(24),
          ),
          dividerColor: Colors.transparent,
          unselectedLabelColor: CustomThemeLocal.neutralColors,
          labelColor: CustomThemeLocal.primaryColors.shade900,
          indicatorColor: Colors.transparent,
          labelPadding: EdgeInsets.zero),
      inputDecorationTheme: InputDecorationTheme(
          fillColor: neutralColors.shade200,
          filled: true,
          isDense: true,
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: const BorderSide(color: primaryColors, width: 1.5)),
          hintStyle: TextStyle(
              color: neutralColors.shade600,
              fontSize: 16,
              fontWeight: FontWeight.normal),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide.none,
          )),
      iconButtonTheme: IconButtonThemeData(style: ButtonStyle()),
      listTileTheme: ListTileThemeData(
          // shape: RoundedRectangleBorder(
          //   side: const BorderSide(
          //       width: 1, style: BorderStyle.solid, color: primaryColors),
          //   borderRadius: BorderRadius.circular(10.0),
          // ),
          titleTextStyle: const TextStyle(fontWeight: FontWeight.bold),
          //selectedTileColor: primaryColors,
          selectedColor: primaryColors,
          textColor: neutralColors.shade900),
      drawerTheme: DrawerThemeData(
          surfaceTintColor: neutralColors.shade200,
          backgroundColor: neutralColors.shade200,
          shadowColor: neutralColors.shade200,
          elevation: 0.0,
          shape: Border.all(width: 0.0, style: BorderStyle.none)
          //scrimColor: neutralColors.shade50
          ));
}
