import 'package:flutter/material.dart';

/// Central color definitions for BananaLens following a strict 60-30-10 rule:
/// - 60% Primary Base: Crisp White (`#FFFFFF`) & Soft Warm Cream (`#FFF6D6`)
/// - 30% Secondary Brand: Banana Yellow (`#FFD23F`), Dark Gold (`#B8860B`), & Deep Gold Ink (`#5C4400`)
/// - 10% Accent: Fresh Banana Leaf Green (`#2F7D46` / `#A3D955` / `#E9F4EC`)
abstract final class AppColors {
  // ── Light Mode (Palet Putih & Kuning: #FFFFFF, #FFF6D6, #FFD23F, #B8860B, #5C4400) ──
  static const Color lBackground = Color(0xFFFFFFFF); // Putih (Latar & Kartu)
  static const Color lSurface = Color(0xFFFFFFFF); // Putih Bersih
  static const Color lPrimarySoft = Color(
    0xFFFFF6D6,
  ); // Krem Muda (Latar Kedua)
  static const Color lBorder = Color(0xFFEFE4B8); // Garis Krem Keemasan Lembut

  static const Color lPrimary = Color(0xFFFFD23F); // Kuning (Tombol & Sorotan)
  static const Color lOnPrimary = Color(
    0xFF5C4400,
  ); // Kuning Tua Pekat (Kontras Tinggi)
  static const Color lAccent = Color(0xFFB8860B); // Kuning Tua (Aksen & Ikon)
  static const Color lAccentWarm = Color(0xFF8A6400); // Kuning Tua Sedang
  static const Color lSurfaceDark = Color(
    0xFF5C4400,
  ); // Kuning Tua Pekat (Blok Gelap)
  static const Color lText = Color(0xFF5C4400); // Kuning Tua Pekat (Teks Utama)
  static const Color lMuted = Color(
    0xFF7D6520,
  ); // Kuning Tua Redup (Teks Sekunder)

  static const Color lLeafGreen = Color(0xFFA3D955); // Light Leaf Tint
  static const Color lLeafStrong = Color(0xFF2F7D46); // Leaf Green Success
  static const Color lLeafSoft = Color(0xFFE9F4EC); // Soft Leaf Green Tint
  static const Color lError = Color(0xFFC43E2B); // Semantic Brick Red

  // ── Dark Mode (Deep Antique Gold Night) ──
  static const Color dBackground = Color(0xFF1A1608); // Deep Gold-Black
  static const Color dSurface = Color(0xFF26200C); // Dark Antique Gold Surface
  static const Color dPrimarySoft = Color(0xFF332B10); // Elevated Gold Surface
  static const Color dSurfaceDark = Color(0xFF120F05); // Deepest Gold Block
  static const Color dPrimary = Color(0xFFFFD23F); // Kuning (Tombol & Sorotan)
  static const Color dOnPrimary = Color(0xFF5C4400); // Kuning Tua Pekat
  static const Color dAccent = Color(
    0xFFE0B438,
  ); // Bright Warm Gold Accent (dark mode contrast)
  static const Color dAccentWarm = Color(0xFFB8860B); // Kuning Tua
  static const Color dLeafGreen = Color(0xFF4CAF6A); // Leaf Green Dark Mode
  static const Color dLeafStrong = Color(0xFF66C782); // Bright Leaf Green
  static const Color dLeafSoft = Color(0xFF1E3524); // Dark Leaf Tint
  static const Color dText = Color(0xFFFFF6D6); // Krem Muda Ink
  static const Color dMuted = Color(0xFFD1C291); // Soft Gold Muted
  static const Color dBorder = Color(0xFF423716); // Dark Gold Hairline
  static const Color dError = Color(0xFFFF6B57); // Soft Coral Red

  static const Color onAccent = Color(0xFFFFFFFF); // Putih di atas Kuning Tua
  static const Color instrumentInk = Color(0xFF5C4400);
  static const Color trackInactive = Color(0xFFFFF6D6);
  static const Color bananaIllustrationBrown = Color(
    0xFF7A4B2A,
  ); // Cokelat kulit pisang matang lanjut/busuk untuk ilustrasi 3 pisang

  // Backward compatibility aliases
  static const Color primarySeed = lPrimary;
  static const Color secondarySeed = lAccent;
  static const Color tertiarySeed = lLeafStrong;
  static const Color lightBackground = lBackground;
  static const Color lightSurface = lSurface;
  static const Color lightSurfaceVariant = lPrimarySoft;
  static const Color darkBackground = dBackground;
  static const Color darkSurface = dSurface;
  static const Color darkSurfaceVariant = dPrimarySoft;
}

/// Semantic colors for fruit ripeness status.
@immutable
class RipenessColors extends ThemeExtension<RipenessColors> {
  const RipenessColors({
    required this.unripe,
    required this.unripeContainer,
    required this.onUnripeContainer,
    required this.ripe,
    required this.ripeContainer,
    required this.onRipeContainer,
    required this.overripe,
    required this.overripeContainer,
    required this.onOverripeContainer,
    required this.rotten,
    required this.rottenContainer,
    required this.onRottenContainer,
  });

  final Color unripe;
  final Color unripeContainer;
  final Color onUnripeContainer;

  final Color ripe;
  final Color ripeContainer;
  final Color onRipeContainer;

  final Color overripe;
  final Color overripeContainer;
  final Color onOverripeContainer;

  final Color rotten;
  final Color rottenContainer;
  final Color onRottenContainer;

  static const RipenessColors light = RipenessColors(
    unripe: Color(0xFF2F7D46),
    unripeContainer: Color(0xFFE9F4EC),
    onUnripeContainer: Color(0xFF1D522D),
    ripe: Color(0xFFFFC914),
    ripeContainer: Color(0xFFFFF9ED),
    onRipeContainer: Color(0xFF5C4400),
    overripe: Color(0xFFC66A28),
    overripeContainer: Color(0xFFFBECE0),
    onOverripeContainer: Color(0xFF5C4400),
    rotten: Color(0xFFC43E2B),
    rottenContainer: Color(0xFFFCE9E6),
    onRottenContainer: Color(0xFF7D2215),
  );

  static const RipenessColors dark = RipenessColors(
    unripe: Color(0xFF4CAF6A),
    unripeContainer: Color(0xFF1E3524),
    onUnripeContainer: Color(0xFFD5F2DD),
    ripe: Color(0xFFFFC914),
    ripeContainer: Color(0xFF44320F),
    onRipeContainer: Color(0xFFFFF9ED),
    overripe: Color(0xFFE38A47),
    overripeContainer: Color(0xFF452815),
    onOverripeContainer: Color(0xFFFFE1C7),
    rotten: Color(0xFFFF6B57),
    rottenContainer: Color(0xFF421C17),
    onRottenContainer: Color(0xFFFFD1CA),
  );

  @override
  RipenessColors copyWith({
    Color? unripe,
    Color? unripeContainer,
    Color? onUnripeContainer,
    Color? ripe,
    Color? ripeContainer,
    Color? onRipeContainer,
    Color? overripe,
    Color? overripeContainer,
    Color? onOverripeContainer,
    Color? rotten,
    Color? rottenContainer,
    Color? onRottenContainer,
  }) {
    return RipenessColors(
      unripe: unripe ?? this.unripe,
      unripeContainer: unripeContainer ?? this.unripeContainer,
      onUnripeContainer: onUnripeContainer ?? this.onUnripeContainer,
      ripe: ripe ?? this.ripe,
      ripeContainer: ripeContainer ?? this.ripeContainer,
      onRipeContainer: onRipeContainer ?? this.onRipeContainer,
      overripe: overripe ?? this.overripe,
      overripeContainer: overripeContainer ?? this.overripeContainer,
      onOverripeContainer: onOverripeContainer ?? this.onOverripeContainer,
      rotten: rotten ?? this.rotten,
      rottenContainer: rottenContainer ?? this.rottenContainer,
      onRottenContainer: onRottenContainer ?? this.onRottenContainer,
    );
  }

  @override
  RipenessColors lerp(ThemeExtension<RipenessColors>? other, double t) {
    if (other is! RipenessColors) {
      return this;
    }
    return RipenessColors(
      unripe: Color.lerp(unripe, other.unripe, t)!,
      unripeContainer: Color.lerp(unripeContainer, other.unripeContainer, t)!,
      onUnripeContainer: Color.lerp(
        onUnripeContainer,
        other.onUnripeContainer,
        t,
      )!,
      ripe: Color.lerp(ripe, other.ripe, t)!,
      ripeContainer: Color.lerp(ripeContainer, other.ripeContainer, t)!,
      onRipeContainer: Color.lerp(onRipeContainer, other.onRipeContainer, t)!,
      overripe: Color.lerp(overripe, other.overripe, t)!,
      overripeContainer: Color.lerp(
        overripeContainer,
        other.overripeContainer,
        t,
      )!,
      onOverripeContainer: Color.lerp(
        onOverripeContainer,
        other.onOverripeContainer,
        t,
      )!,
      rotten: Color.lerp(rotten, other.rotten, t)!,
      rottenContainer: Color.lerp(rottenContainer, other.rottenContainer, t)!,
      onRottenContainer: Color.lerp(
        onRottenContainer,
        other.onRottenContainer,
        t,
      )!,
    );
  }
}
