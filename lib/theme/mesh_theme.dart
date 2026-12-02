import 'package:flutter/material.dart';
import 'package:mco_service/mco_service.dart' show McoT0;
import '../helpers/signal_reading_text.dart';
import '../widgets/snr_indicator.dart' show snrUiFromSNR;

import '../helpers/readable_accent.dart';
import '../models/custom_theme.dart';
import 'mcoa_theme_style.dart';
import '../widgets/themed_icon.dart';

/// MeshCore palette — high-contrast slate surfaces with sky-blue accents.
class MeshPalette {
  MeshPalette._();

  // Surfaces shared with the map overlays and navigation.
  static const bg = Color(0xFF0B1220);
  static const bg1 = Color(0xFF0F172A);
  static const bg2 = Color(0xFF162033);
  static const bg3 = Color(0xFF1E293B);
  static const bg4 = Color(0xFF334155);

  // Lines — lifted for clearer element separation on the near-black surface
  static const line = Color(0xFF2A3850);
  static const line2 = Color(0xFF3B4A61);
  static const line3 = Color(0xFF546376);

  // Ink — muted tones brightened for readable secondary/tertiary text in dark
  static const ink = Color(0xFFF8FAFC);
  static const ink2 = Color(0xFFD5DEE9);
  static const ink3 = Color(0xFFAAB6C6);
  static const ink4 = Color(0xFF828FA3);

  // Signal-quality green (used only for SNR coloring, not UI chrome)
  static const signal = Color(0xFF22C55E);
  static const signalDim = Color(0xFF16A34A);

  // Warn
  static const warn = Color(0xFFF59E0B);
  static const warnDim = Color(0xFFD97706);
  static const warnBg = Color(0x1FF59E0B);
  static const warnLine = Color(0x66F59E0B);

  // Alert
  static const alert = Color(0xFFEF4444);
  static const alertBg = Color(0x1FEF4444);
  static const alertLine = Color(0x66EF4444);

  // Blue — primary map/app accent
  static const blue = Color(0xFF0EA5E9);
  static const blueDim = Color(0xFF0284C7);
  static const blueBg = Color(0x290EA5E9);
  static const blueLine = Color(0x800EA5E9);

  // Magenta
  static const magenta = Color(0xFFDE7FDB);
  static const magentaBg = Color(0x1CDE7FDB);
  static const magentaLine = Color(0x47DE7FDB);

  // Me bubble (dusk blue)
  static const me = Color(0xFF0C4A6E);
  static const meBorder = Color(0xFF0369A1);
  static const meInk = Color(0xFFF0F9FF);

  // ── Light variant (used when user explicitly picks light theme)
  static const lightBg = Color(0xFFF4F6F8);
  static const lightBg1 = Color(0xFFEAEEF2);
  static const lightBg2 = Color(0xFFDFE5EA);
  static const lightLine = Color(0xFFC3CCD4);
  static const lightInk = Color(0xFF10161B);
  static const lightInk2 = Color(0xFF3C4853);
  static const lightInk3 = Color(0xFF69767F);
  static const lightBlue = Color(0xFF2F6EA8);

  // Theme-aware accessors for chrome (panels, controls) that is currently
  // hardcoded to the dark palette. Semantic colors (signal/warn/alert/blue…)
  // are intentionally left constant.
  static bool _dark(Brightness b) => b == Brightness.dark;

  static Color bgOn(Brightness b) => _dark(b) ? bg : lightBg;
  static Color bg1On(Brightness b) => _dark(b) ? bg1 : lightBg1;
  static Color bg2On(Brightness b) => _dark(b) ? bg2 : lightBg2;
  static Color bg3On(Brightness b) => _dark(b) ? bg3 : lightBg2;
  static Color lineOn(Brightness b) => _dark(b) ? line : lightLine;
  static Color line2On(Brightness b) => _dark(b) ? line2 : lightLine;
  static Color line3On(Brightness b) => _dark(b) ? line3 : lightLine;
  static Color inkOn(Brightness b) => _dark(b) ? ink : lightInk;
  static Color ink2On(Brightness b) => _dark(b) ? ink2 : lightInk2;
  static Color ink3On(Brightness b) => _dark(b) ? ink3 : lightInk3;
  static Color ink4On(Brightness b) => _dark(b) ? ink4 : lightInk3;
}

/// High-contrast semantic colors for UI rendered over variable map tiles.
class MapPalette {
  MapPalette._();

  static const online = Color(0xFF22C55E);
  static const offline = Color(0xFF6B7280);
  static const stale = Color(0xFFF59E0B);
  static const repeater = Color(0xFF2563EB);
  static const router = Color(0xFF7C3AED);
  static const batteryLow = Color(0xFFEF4444);
  static const cluster = Color(0xFFF97316);
  static const selected = Color(0xFF0EA5E9);
  static const sensor = Color(0xFF0F766E);
  static const shared = Color(0xFF0369A1);

  static const panelLight = Color(0xF0FFFFFF);
  static const panelDark = Color(0xF50B1220);
  static const textPrimary = Color(0xFFF8FAFC);
  static const textSecondary = Color(0xFFCBD5E1);
  static const textMuted = Color(0xFF94A3B8);
  static const border = Color(0x5264758B);
  static const markerOutline = Colors.white;
  static const markerShadow = Color(0xB3000000);

  // Light-theme counterparts for the floating map chrome (panels, search bar,
  // chips, FABs). Marker colors above stay constant across themes.
  static const _panelTextPrimaryLight = Color(0xFF0F172A);
  static const _panelTextSecondaryLight = Color(0xFF475569);
  static const _panelTextMutedLight = Color(0xFF64748B);
  static const _panelBorderLight = Color(0x33475569);

  static bool _isDark(Brightness b) => b == Brightness.dark;

  /// Floating panel / control background for the current theme.
  static Color panelOn(Brightness b) => _isDark(b) ? panelDark : panelLight;

  /// Border for floating panels / controls for the current theme.
  static Color borderOn(Brightness b) =>
      _isDark(b) ? border : _panelBorderLight;

  static Color textPrimaryOn(Brightness b) =>
      _isDark(b) ? textPrimary : _panelTextPrimaryLight;

  static Color textSecondaryOn(Brightness b) =>
      _isDark(b) ? textSecondary : _panelTextSecondaryLight;

  static Color textMutedOn(Brightness b) =>
      _isDark(b) ? textMuted : _panelTextMutedLight;
}

/// High-contrast colors for line-of-sight maps and elevation profiles.
class LosPalette {
  LosPalette._();

  static const terrain = Color(0xFFA3E635);
  static const beam = Color(0xFF38BDF8);
  static const horizon = Color(0xFFFBBF24);
  static const blocked = Color(0xFFEF4444);
  static const marginal = Color(0xFFF59E0B);
  static const clear = Color(0xFF22C55E);
  static const selected = Color(0xFF0EA5E9);
  static const chartBackground = Color(0xFF0B1220);
  static const panelDark = Color(0xF00F172A);
  static const panelLight = Color(0xF5FFFFFF);
  static const text = Color(0xFFF8FAFC);
  static const textMuted = Color(0xFFCBD5E1);
  static const border = Color(0x5264758B);
  static const shadow = Color(0x99000000);
}

/// Named font stacks — Flutter falls back to system fonts when the named
/// family isn't installed, keeping things working without bundled assets.
/// Colours addressable from message markup — `[r]red[/r]` and friends. Keys
/// match `MessageMarkup.colorKeys`; the parser owns the syntax, this owns the
/// pigment. Values are picked to stay readable on both the light and the dark
/// surface, which is why "white" and "black" are softened off the extremes.
class MarkupPalette {
  MarkupPalette._();

  static const Map<String, Color> colors = {
    'r': Color(0xFFEF4444), // red
    'g': Color(0xFF22C55E), // green
    'b': Color(0xFF3B82F6), // blue
    'y': Color(0xFFEAB308), // yellow
    'o': Color(0xFFF97316), // orange
    'lb': Color(0xFF38BDF8), // light blue
    'p': Color(0xFFA855F7), // purple
    'w': Color(0xFFF8FAFC), // white
    'bk': Color(0xFF0B0F14), // black
    'gr': Color(0xFF94A3B8), // grey
  };

  static Color? of(String? key) => key == null ? null : colors[key];
}

class MeshFonts {
  MeshFonts._();

  static const sans = 'Inter';
  static const mono = 'JetBrains Mono';
  static const display = 'Instrument Serif';
  static const emoji = 'Noto Color Emoji';

  static const List<String> sansFallback = [
    'system-ui',
    '-apple-system',
    'Roboto',
    'Noto Sans',
    'sans-serif',
  ];
  static const List<String> monoFallback = [
    'SF Mono',
    'Menlo',
    'Consolas',
    'Roboto Mono',
    'monospace',
  ];
  static const List<String> displayFallback = [
    'Cormorant Garamond',
    'Georgia',
    'Times New Roman',
    'serif',
  ];
  static const List<String> emojiFallback = [
    'Apple Color Emoji',
    'Segoe UI Emoji',
    'Noto Emoji',
  ];
}

/// Radii used consistently across the app.
class MeshRadii {
  MeshRadii._();
  static const xs = 6.0;
  static const sm = 10.0;
  static const md = 14.0;
  static const lg = 18.0;
  static const xl = 24.0;
  static const pill = 999.0;
}

/// Accent for the own-position marker and optional tint for map tiles.
@immutable
class MeshMapTheme extends ThemeExtension<MeshMapTheme> {
  /// Selection, own-position and route color.
  final Color accent;

  /// Washed over map tiles; null leaves tiles untouched.
  final Color? tileTint;

  const MeshMapTheme({required this.accent, this.tileTint});

  static const standard = MeshMapTheme(accent: MapPalette.selected);

  /// How strongly [tileTint] colors the tiles.
  static const double tileTintStrength = 0.22;

  static MeshMapTheme of(BuildContext context) =>
      Theme.of(context).extension<MeshMapTheme>() ?? standard;

  @override
  MeshMapTheme copyWith({Color? accent, Color? tileTint}) {
    return MeshMapTheme(
      accent: accent ?? this.accent,
      tileTint: tileTint ?? this.tileTint,
    );
  }

  @override
  MeshMapTheme lerp(MeshMapTheme? other, double t) {
    if (other == null) return this;
    return MeshMapTheme(
      accent: Color.lerp(accent, other.accent, t)!,
      tileTint: Color.lerp(tileTint, other.tileTint, t),
    );
  }
}

/// Colors for your own (outgoing) chat bubbles. Part of the theme so custom
/// themes can tint them with their accent.
@immutable
class MeshBubbleTheme extends ThemeExtension<MeshBubbleTheme> {
  final Color me;
  final Color meBorder;
  final Color meInk;

  const MeshBubbleTheme({
    required this.me,
    required this.meBorder,
    required this.meInk,
  });

  /// The stock dusk-blue bubble used by the built-in light and dark themes.
  static const standard = MeshBubbleTheme(
    me: MeshPalette.me,
    meBorder: MeshPalette.meBorder,
    meInk: MeshPalette.meInk,
  );

  static MeshBubbleTheme of(BuildContext context) =>
      Theme.of(context).extension<MeshBubbleTheme>() ?? standard;

  @override
  MeshBubbleTheme copyWith({Color? me, Color? meBorder, Color? meInk}) {
    return MeshBubbleTheme(
      me: me ?? this.me,
      meBorder: meBorder ?? this.meBorder,
      meInk: meInk ?? this.meInk,
    );
  }

  @override
  MeshBubbleTheme lerp(MeshBubbleTheme? other, double t) {
    if (other == null) return this;
    return MeshBubbleTheme(
      me: Color.lerp(me, other.me, t)!,
      meBorder: Color.lerp(meBorder, other.meBorder, t)!,
      meInk: Color.lerp(meInk, other.meInk, t)!,
    );
  }
}

/// Shared helpers exposed via [MeshTheme.of].
class MeshTheme {
  MeshTheme._();

  static final ThemeData _dark = _stockDark();
  static final ThemeData _light = _stockLight();

  static ThemeData dark() => _dark;
  static ThemeData light() => _light;

  static ThemeData _stockDark() {
    const scheme = ColorScheme.dark(
      primary: MeshPalette.blue,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFF075985),
      onPrimaryContainer: Colors.white,
      secondary: MeshPalette.magenta,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFF331A33),
      onSecondaryContainer: Colors.white,
      tertiary: MeshPalette.warn,
      onTertiary: Color(0xFF0B1220),
      tertiaryContainer: Color(0xFF78350F),
      onTertiaryContainer: Colors.white,
      error: MeshPalette.alert,
      onError: Colors.white,
      errorContainer: Color(0xFF7F1D1D),
      onErrorContainer: Colors.white,
      surface: MeshPalette.bg,
      onSurface: MeshPalette.ink,
      surfaceContainerLowest: MeshPalette.bg,
      surfaceContainerLow: MeshPalette.bg1,
      surfaceContainer: MeshPalette.bg1,
      surfaceContainerHigh: MeshPalette.bg2,
      surfaceContainerHighest: MeshPalette.bg3,
      onSurfaceVariant: MeshPalette.ink2,
      outline: MeshPalette.line2,
      outlineVariant: MeshPalette.line,
      shadow: Colors.black,
      scrim: Colors.black54,
      inverseSurface: MeshPalette.ink,
      onInverseSurface: MeshPalette.bg,
      inversePrimary: MeshPalette.blueDim,
    );
    return _build(scheme, Brightness.dark);
  }

  static ThemeData _stockLight() {
    const scheme = ColorScheme.light(
      primary: MeshPalette.lightBlue,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFD3E4F5),
      onPrimaryContainer: Color(0xFF12354F),
      secondary: Color(0xFF8C4A8A),
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFEFD6EE),
      onSecondaryContainer: Color(0xFF3D1A3C),
      tertiary: Color(0xFF9A5B16),
      onTertiary: Colors.white,
      tertiaryContainer: Color(0xFFF8E3C9),
      onTertiaryContainer: Color(0xFF4A2A05),
      error: Color(0xFFB53D2F),
      onError: Colors.white,
      errorContainer: Color(0xFFF6D9D4),
      onErrorContainer: Color(0xFF5C1A12),
      surface: MeshPalette.lightBg,
      onSurface: MeshPalette.lightInk,
      surfaceContainerLowest: MeshPalette.lightBg,
      surfaceContainerLow: MeshPalette.lightBg1,
      surfaceContainer: MeshPalette.lightBg1,
      surfaceContainerHigh: MeshPalette.lightBg2,
      surfaceContainerHighest: Color(0xFFD2DAE1),
      onSurfaceVariant: MeshPalette.lightInk2,
      outline: MeshPalette.lightLine,
      outlineVariant: Color(0xFFD8DEE5),
    );
    return _build(scheme, Brightness.light);
  }

  /// Builds a full theme from a user's two-color [CustomTheme].
  ///
  /// Surfaces are stepped from the background toward the text color, so any
  /// background yields evenly separated cards, inputs and borders. Text is
  /// near-white on dark backgrounds and near-black on light ones. Status
  /// colors (warning, error, secondary) come from the stock theme of the
  /// same brightness so they keep their meaning.
  static ThemeData fromCustom(CustomTheme custom) {
    final dark = custom.isDark;
    final bg = custom.background;
    final accent = custom.accent;
    final ink = readableAccent(dark ? MeshPalette.ink : MeshPalette.lightInk, bg);
    Color step(double t) => Color.lerp(bg, ink, t)!;
    Color onColor(Color color) => readableAccent(
      isDarkColor(color) ? Colors.white : MeshPalette.lightInk,
      color,
    );

    final base = (dark ? MeshTheme.dark() : MeshTheme.light()).colorScheme;
    final primaryContainer = Color.lerp(bg, accent, 0.4)!;
    final scheme = base.copyWith(
      primary: accent,
      onPrimary: onColor(accent),
      primaryContainer: primaryContainer,
      onPrimaryContainer: onColor(primaryContainer),
      surface: bg,
      onSurface: ink,
      surfaceContainerLowest: bg,
      surfaceContainerLow: step(dark ? 0.04 : 0.035),
      surfaceContainer: step(dark ? 0.04 : 0.035),
      surfaceContainerHigh: step(dark ? 0.08 : 0.07),
      surfaceContainerHighest: step(dark ? 0.13 : 0.11),
      onSurfaceVariant: step(dark ? 0.8 : 0.75),
      outline: step(dark ? 0.28 : 0.24),
      outlineVariant: step(dark ? 0.15 : 0.13),
      inverseSurface: ink,
      onInverseSurface: bg,
      inversePrimary: Color.lerp(accent, bg, 0.3),
    );

    final me = Color.lerp(bg, accent, dark ? 0.35 : 0.22)!;
    return McoaThemeStyle.apply(_build(
      scheme,
      dark ? Brightness.dark : Brightness.light,
      bubble: MeshBubbleTheme(me: me, meBorder: accent, meInk: onColor(me)),
      icons: MeshIconTheme(custom.icons),
      map: MeshMapTheme(accent: accent, tileTint: bg),
    ), custom.mcoa);
  }

  static ThemeData _build(
    ColorScheme scheme,
    Brightness brightness, {
    MeshBubbleTheme bubble = MeshBubbleTheme.standard,
    MeshIconTheme icons = MeshIconTheme.none,
    MeshMapTheme map = MeshMapTheme.standard,
  }) {
    final baseText =
        Typography.material2021(
          platform: TargetPlatform.android,
          colorScheme: scheme,
        ).black.apply(
          bodyColor: scheme.onSurface,
          displayColor: scheme.onSurface,
          fontFamily: MeshFonts.sans,
          fontFamilyFallback: MeshFonts.sansFallback,
        );

    final snackBarBackground = scheme.surfaceContainerHigh;
    final snackBarForeground = readableAccent(
      scheme.onSurface, snackBarBackground,
    );
    return ThemeData(
      useMaterial3: true,
      extensions: [bubble, icons, map, McoT0(
        b: (value, sf) => snrUiFromSNR(value, sf).color,
        c: (value) => loraRssiColor(value),
      )],
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      canvasColor: scheme.surface,
      fontFamily: MeshFonts.sans,
      fontFamilyFallback: MeshFonts.sansFallback,
      textTheme: baseText,
      dividerColor: scheme.outlineVariant,
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: MeshFonts.sans,
          fontFamilyFallback: MeshFonts.sansFallback,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
          color: scheme.onSurface,
        ),
        iconTheme: IconThemeData(color: scheme.onSurface),
        shape: Border(
          bottom: BorderSide(color: scheme.outlineVariant, width: 1),
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          side: BorderSide(color: scheme.outlineVariant, width: 1),
        ),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        textColor: scheme.onSurface,
        tileColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.pill),
        ),
        extendedTextStyle: const TextStyle(
          fontFamily: MeshFonts.sans,
          fontFamilyFallback: MeshFonts.sansFallback,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(MeshRadii.pill),
          ),
          textStyle: const TextStyle(
            fontFamily: MeshFonts.sans,
            fontFamilyFallback: MeshFonts.sansFallback,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.outline),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(MeshRadii.pill),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(MeshRadii.pill),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHigh,
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          borderSide: BorderSide(color: scheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        side: BorderSide(color: scheme.outlineVariant),
        labelStyle: TextStyle(
          fontFamily: MeshFonts.sans,
          fontFamilyFallback: MeshFonts.sansFallback,
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: scheme.onSurfaceVariant,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.pill),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.primary,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: MeshFonts.sans,
            fontFamilyFallback: MeshFonts.sansFallback,
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            letterSpacing: 0.1,
            color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
            size: 22,
          );
        }),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: scheme.surfaceContainerLow,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(MeshRadii.lg),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.lg),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: snackBarBackground,
        contentTextStyle: TextStyle(color: snackBarForeground, fontSize: 16),
        actionTextColor: snackBarForeground,
        disabledActionTextColor: scheme.onSurfaceVariant,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: scheme.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
        ),
      ),
      iconTheme: IconThemeData(color: scheme.onSurfaceVariant, size: 22),
      splashFactory: InkSparkle.splashFactory,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
        },
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: scheme.primary.withValues(alpha: 0.16),
          selectedForegroundColor: scheme.primary,
          side: BorderSide(color: scheme.outlineVariant),
          textStyle: const TextStyle(
            fontFamily: MeshFonts.sans,
            fontFamilyFallback: MeshFonts.sansFallback,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.onPrimary
              : scheme.onSurfaceVariant,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.surfaceContainerHighest,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Colors.transparent
              : scheme.outline,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: scheme.primary,
        inactiveTrackColor: scheme.surfaceContainerHighest,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary.withValues(alpha: 0.12),
        valueIndicatorColor: scheme.surfaceContainerHighest,
        valueIndicatorTextStyle: TextStyle(
          fontFamily: MeshFonts.mono,
          fontFamilyFallback: MeshFonts.monoFallback,
          color: scheme.onSurface,
          fontSize: 12,
        ),
        trackHeight: 3,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: scheme.primary,
        unselectedLabelColor: scheme.onSurfaceVariant,
        indicatorColor: scheme.primary,
        dividerColor: scheme.outlineVariant,
        labelStyle: const TextStyle(
          fontFamily: MeshFonts.sans,
          fontFamilyFallback: MeshFonts.sansFallback,
          fontSize: 13.5,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: MeshFonts.sans,
          fontFamilyFallback: MeshFonts.sansFallback,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHigh,
        circularTrackColor: Colors.transparent,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(MeshRadii.sm),
          border: Border.all(color: scheme.outline),
        ),
        textStyle: TextStyle(color: scheme.onSurface, fontSize: 12),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(MeshRadii.pill),
          ),
          textStyle: const TextStyle(
            fontFamily: MeshFonts.sans,
            fontFamilyFallback: MeshFonts.sansFallback,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  /// Mono text style — sizes default to the body size Inter is using.
  static TextStyle mono({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: MeshFonts.mono,
      fontFamilyFallback: MeshFonts.monoFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing ?? 0.2,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  /// Serif display style.
  static TextStyle display({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: MeshFonts.display,
      fontFamilyFallback: MeshFonts.displayFallback,
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.w400,
      color: color,
      letterSpacing: letterSpacing ?? -0.2,
    );
  }

  /// Section-accent / chip label — sans for legibility, with light tracking
  /// to keep the "label" feel that section headers rely on.
  static TextStyle accentLabel({Color? color, double? fontSize}) {
    return TextStyle(
      fontFamily: MeshFonts.sans,
      fontFamilyFallback: MeshFonts.sansFallback,
      fontSize: fontSize ?? 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
      color: color,
    );
  }

  /// Color-emoji style with platform fallbacks and stable vertical metrics.
  static TextStyle emoji({double fontSize = 28}) {
    return TextStyle(
      fontFamily: MeshFonts.emoji,
      fontFamilyFallback: MeshFonts.emojiFallback,
      fontSize: fontSize,
      height: 1,
    );
  }

  /// Color-code an SNR value for consistency across the app.
  static Color snrColor(num? snr, {required bool blocked}) {
    if (blocked) return MeshPalette.alert;
    if (snr == null) return MeshPalette.ink3;
    if (snr > -5) return MeshPalette.signal;
    if (snr > -12) return MeshPalette.warn;
    return MeshPalette.alert;
  }
}
