
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/services/settings_service.dart';

/// ZHR Music visual primitives.
abstract final class PrismColors {
  // ── Surfaces ──────────────────────────────────────────────────────────
  // Dark: ZHR Music navy layers.
  static const ink = Color(0xFF080D18);
  static const inkLow = Color(0xFF0C1525);
  static const inkRaised = Color(0xFF101C30);
  static const inkHigh = Color(0xFF14243B);
  static const inkHighest = Color(0xFF1B2F4B);

  // Light: warm paper.
  static const paper = Color(0xFFF6F5F2);
  static const paperLow = Color(0xFFFBFAF8);
  static const paperRaised = Color(0xFFFFFFFF);
  static const paperHigh = Color(0xFFF0EEE9);
  static const paperHighest = Color(0xFFE7E4DD);

  // ── Accent ────────────────────────────────────────────────────────────
  static const accentDark = Color(0xFF087BFF);
  static const accentLight = Color(0xFF087BFF);
  static const accentContainerDark = Color(0xFF102B50);
  static const accentContainerLight = Color(0xFFDCEBFF);

  // ── Semantic ──────────────────────────────────────────────────────────
  static const danger = Color(0xFFFF5D6C);
  static const dangerLight = Color(0xFFC4303E);
  static const successDark = Color(0xFF34C77B);
  static const successLight = Color(0xFF1E8F55);
  static const warningDark = Color(0xFFFFB35C);
  static const warningLight = Color(0xFFA96400);

  /// Scrim over artwork and hero imagery.
  static const scrim = Color(0x8C000000);
  static const scrimHeavy = Color(0xB3000000);

  /// Readable foreground on top of [scrim].
  static const onScrim = Color(0xFFFFFFFF);

  // ── Data colours ──────────────────────────────────────────────────────
  static const brandApple = Color(0xFFFA57C1);
  static const brandSpotify = Color(0xFF1DB954);
  static const brandYouTube = Color(0xFFFF5252);
  static const brandBillboard = Color(0xFFFFC53D);
  static const brandLastfm = Color(0xFFD51007);

  // ── Rank medals ───────────────────────────────────────────────────────
  static const medalGold = Color(0xFFFFD700);
  static const medalSilver = Color(0xFFC0C0C0);
  static const medalBronze = Color(0xFFCD7F32);

  // ── Data hues ─────────────────────────────────────────────────────────
  static const dataBlue = Color(0xFF5B9CF6);
  static const dataCoral = Color(0xFFFF6B5E);
  static const dataTeal = Color(0xFF2FBF9B);
  static const dataAmber = Color(0xFFF2B33D);
  static const dataViolet = Color(0xFF8B7BFF);
  static const dataPink = Color(0xFFF07EB0);
  static const dataOrange = Color(0xFFFF9A4D);
  static const dataSlate = Color(0xFF8FA1B3);

  static const dataHues = [
    dataBlue,
    dataCoral,
    dataTeal,
    dataAmber,
    dataViolet,
    dataPink,
    dataOrange,
    dataSlate,
  ];

  /// Logo mark only. Never use for surfaces.
  static const spectrum = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF62E8FF), Color(0xFFA978FF), Color(0xFFFF5CC8)],
  );

  /// Readable glyph/label colour on top of [background].
  static Color onColor(Color background) =>
      background.computeLuminance() > 0.17
          ? const Color(0xFF050608)
          : const Color(0xFFFFFFFF);
}

/// Theme-extension tokens consumed by widgets via `context.prismSpec`.
@immutable
class PrismSpec extends ThemeExtension<PrismSpec> {
  const PrismSpec({
    required this.accent,
    required this.accentSoft,
    required this.onAccent,
    required this.success,
    required this.warning,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.hairline,
    required this.scrim,
    this.glassFill = const Color(0xB8141826),
    this.glassHighlight = const Color(0x26FFFFFF),
    this.blurSigma = 20.0,
  });

  final Color accent;
  final Color accentSoft;
  final Color onAccent;
  final Color success;
  final Color warning;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color hairline;
  final Color scrim;
  final Color glassFill;
  final Color glassHighlight;
  final double blurSigma;

  static PrismSpec of(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final resolved = theme.extension<PrismSpec>() ??
        PrismSpec(
          accent: scheme.primary,
          accentSoft: scheme.primary.withValues(alpha: 0.12),
          onAccent: PrismColors.onColor(scheme.primary),
          success: isDark ? PrismColors.successDark : PrismColors.successLight,
          warning: isDark ? PrismColors.warningDark : PrismColors.warningLight,
          skeletonBase: scheme.surfaceContainerHigh,
          skeletonHighlight: scheme.surfaceContainerHighest,
          hairline: scheme.outlineVariant,
          scrim: PrismColors.scrim,
          glassFill:
              scheme.surfaceContainerHigh.withValues(alpha: isDark ? 0.72 : 0.82),
          glassHighlight: Colors.white.withValues(alpha: isDark ? 0.14 : 0.72),
          blurSigma: 20.0,
        );

    final highContrast = MediaQuery.maybeHighContrastOf(context) ?? false;
    if (highContrast) {
      return resolved.copyWith(
        blurSigma: 0.0,
        glassFill: scheme.surfaceContainerHigh,
        hairline: scheme.outline,
      );
    }
    return resolved;
  }

  @override
  PrismSpec copyWith({
    Color? accent,
    Color? accentSoft,
    Color? onAccent,
    Color? success,
    Color? warning,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? hairline,
    Color? scrim,
    Color? glassFill,
    Color? glassHighlight,
    double? blurSigma,
  }) =>
      PrismSpec(
        accent: accent ?? this.accent,
        accentSoft: accentSoft ?? this.accentSoft,
        onAccent: onAccent ?? this.onAccent,
        success: success ?? this.success,
        warning: warning ?? this.warning,
        skeletonBase: skeletonBase ?? this.skeletonBase,
        skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
        hairline: hairline ?? this.hairline,
        scrim: scrim ?? this.scrim,
        glassFill: glassFill ?? this.glassFill,
        glassHighlight: glassHighlight ?? this.glassHighlight,
        blurSigma: blurSigma ?? this.blurSigma,
      );

  @override
  PrismSpec lerp(PrismSpec? other, double t) {
    if (other is! PrismSpec) return this;
    return PrismSpec(
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      hairline: Color.lerp(hairline, other.hairline, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      glassFill: Color.lerp(glassFill, other.glassFill, t)!,
      glassHighlight: Color.lerp(glassHighlight, other.glassHighlight, t)!,
      blurSigma: lerpDouble(blurSigma, other.blurSigma, t),
    );
  }

  static double lerpDouble(double a, double b, double t) =>
      a + (b - a) * t;

  @override
  bool operator ==(Object other) =>
      other is PrismSpec &&
      other.accent == accent &&
      other.accentSoft == accentSoft &&
      other.onAccent == onAccent &&
      other.success == success &&
      other.warning == warning &&
      other.skeletonBase == skeletonBase &&
      other.skeletonHighlight == skeletonHighlight &&
      other.hairline == hairline &&
      other.scrim == scrim &&
      other.glassFill == glassFill &&
      other.glassHighlight == glassHighlight &&
      other.blurSigma == blurSigma;

  @override
  int get hashCode => Object.hash(
        accent,
        accentSoft,
        onAccent,
        success,
        warning,
        skeletonBase,
        skeletonHighlight,
        hairline,
        scrim,
        glassFill,
        glassHighlight,
        blurSigma,
      );
}

extension PrismThemeX on BuildContext {
  ThemeData get prismTheme => Theme.of(this);
  ColorScheme get prismColors => Theme.of(this).colorScheme;
  PrismSpec get prismSpec => PrismSpec.of(this);
  bool get isPrismDark => Theme.of(this).brightness == Brightness.dark;
}

/// Spacing scale used consistently across all views and collection routes.
abstract final class PrismSpacing {
  static const xxs = 2.0;
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
  static const xxxl = 32.0;

  static const gutter = 20.0;
  static const railGap = 12.0;
}

/// Radius scale used across the app.
abstract final class PrismRadius {
  static const xs = 6.0;
  static const sm = 10.0;
  static const md = 14.0;
  static const lg = 18.0;
  static const xl = 24.0;
  static const pill = 999.0;
}

/// Icon size scale.
abstract final class PrismIconSize {
  static const xs = 14.0;
  static const sm = 16.0;
  static const md = 20.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;
}

/// Text roles the Material theme has no slot for.
abstract final class PrismText {
  static TextStyle? overline(BuildContext context) =>
      Theme.of(context).textTheme.labelMedium?.copyWith(
            letterSpacing: 0.8,
            fontWeight: FontWeight.w600,
          );

  static TextStyle? tabular(TextStyle? style) => style?.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
      );
}

/// Vinyl turntable hardware.
abstract final class VinylHardware {
  static const platter = Color(0xFF161619);
  static const platterShadow = Color(0x8C000000);
  static const discCore = Color(0xFF26262C);
  static const discMid = Color(0xFF141416);
  static const discInner = Color(0xFF1D1D21);
  static const discEdge = Color(0xFF0F0F10);
  static const grooveLight = Color(0xFF6E6E78);
  static const grooveMid = Color(0xFF323238);
  static const grooveDeep = Color(0xFF1C1C20);
  static const grooveSoft = Color(0xFF4E4E56);
  static const labelLight = Color(0xFFE8E8EE);
  static const labelMid = Color(0xFFA8A8B2);
  static const labelDark = Color(0xFF686870);
  static const labelDeep = Color(0xFF383840);
  static const spindle = Color(0xFFC0C0C8);
  static const tonearmBody = Color(0xFF222226);
  static const tonearmDark = Color(0xFF141416);
  static const tonearmHub = Color(0xFF1A1A1E);
  static const needlePost = Color(0xFF121214);
  static const brass = Color(0xFFD4AF37);
  static const stopRed = Color(0xFFFF453A);
  static const sheenLight = Color(0xFF5E5E68);
  static const sheenMid = Color(0xFF2C2C32);
  static const sheenDeep = Color(0xFF141416);
}

/// Standard motion durations + curve with reduced-motion support.
abstract final class PrismMotion {
  static const fast = Duration(milliseconds: 150);
  static const base = Duration(milliseconds: 220);
  static const slow = Duration(milliseconds: 320);
  static const curve = Curves.easeOutCubic;

  static bool isReducedMotion(BuildContext context) {
    final systemDisabled =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    bool userDisabled = false;
    try {
      userDisabled = SettingsService.instance.reducedMotionMode;
    } catch (_) {}
    return systemDisabled || userDisabled;
  }

  static Duration duration(BuildContext context, Duration standard) {
    return isReducedMotion(context) ? Duration.zero : standard;
  }

  static Duration fastOf(BuildContext context) => duration(context, fast);
  static Duration baseOf(BuildContext context) => duration(context, base);
  static Duration slowOf(BuildContext context) => duration(context, slow);
}

/// Tactile feedback vocabulary for spatial interactions.
abstract final class PrismHaptics {
  static void selection() => HapticFeedback.selectionClick();
  static void light() => HapticFeedback.lightImpact();
  static void medium() => HapticFeedback.mediumImpact();
}
