import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:fruitlens/core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/harvest_colors.dart';
import 'industrial_art.dart';

/// Flat Editorial Hero Scan Card in Ripe Banana Gold + Roasted Cocoa Brown,
/// accented with 3 gently floating outlined bananas (no background box, non-clickable).
class HomeHeroScanCard extends StatefulWidget {
  const HomeHeroScanCard({
    super.key,
    required this.onScanTap,
    required this.onGalleryTap,
    this.isBusy = false,
  });

  final VoidCallback onScanTap;
  final VoidCallback? onGalleryTap;
  final bool isBusy;

  @override
  State<HomeHeroScanCard> createState() => _HomeHeroScanCardState();
}

class _HomeHeroScanCardState extends State<HomeHeroScanCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;
  bool _started = false;

  static bool get _isTestEnvironment => WidgetsBinding.instance.runtimeType
      .toString()
      .contains('TestWidgetsFlutterBinding');

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
      value: 0.25,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (!reduceMotion && !_isTestEnvironment) {
      _floatController.repeat();
    }
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final harvest = context.harvest;
    final isDark = theme.brightness == Brightness.dark;
    final cardBg = theme.colorScheme.surface;
    final textInk = theme.colorScheme.onSurface;
    final accentGold = isDark ? theme.colorScheme.primary : harvest.accent;
    final primaryYellow = theme.colorScheme.primary;
    final onPrimaryYellow = theme.colorScheme.onPrimary;

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppDimens.rHero),
        border: Border.all(
          color: isDark ? harvest.border : accentGold.withValues(alpha: 0.28),
          width: 1.2,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: CustomPaint(
        foregroundPainter: ScannerCornerPainter(
          color: accentGold.withValues(alpha: isDark ? 0.65 : 0.85),
          bracketLength: 14,
          strokeWidth: 2.0,
          inset: 7,
          style: ScannerCornerStyle.diagonal2,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimens.s8 + 2,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: harvest.primarySoft,
                            borderRadius: BorderRadius.circular(
                              AppDimens.rSharp,
                            ),
                            border: Border.all(
                              color: accentGold.withValues(alpha: 0.45),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            'DETEKSI INSTAN // AI',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: accentGold,
                              fontWeight: FontWeight.w800,
                              fontSize: 10,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppDimens.s12),
                        Text(
                          'Pindai Pisang',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: textInk,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            height: 1.12,
                          ),
                        ),
                        const SizedBox(height: AppDimens.s4),
                        Text(
                          'Ketahui tingkat kematangan pisang dan temukan rekomendasi olahan yang cocok.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: harvest.muted,
                            height: 1.38,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppDimens.s8),
                  IgnorePointer(
                    child: _FloatingBananasCluster(
                      animation: _floatController,
                      strokeColor: isDark ? primaryYellow : AppColors.lText,
                      yellowFill: harvest.ripe,
                      greenFill: harvest.unripe,
                      brownFill: AppColors.bananaIllustrationBrown,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.s16),
              Row(
                children: [
                  Material(
                    color: primaryYellow,
                    borderRadius: BorderRadius.circular(AppDimens.rButton),
                    child: InkWell(
                      onTap: widget.isBusy ? null : widget.onScanTap,
                      borderRadius: BorderRadius.circular(AppDimens.rButton),
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimens.s16,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              widget.onGalleryTap == null
                                  ? Icons.folder_open_outlined
                                  : Icons.center_focus_weak_rounded,
                              color: onPrimaryYellow,
                              size: 18,
                            ),
                            const SizedBox(width: AppDimens.s8),
                            Text(
                              widget.onGalleryTap == null
                                  ? AppStrings.windowsPickImage
                                  : 'Scan Pisang',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: onPrimaryYellow,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (widget.onGalleryTap != null) ...[
                    const SizedBox(width: AppDimens.s8),
                    Material(
                      color: harvest.primarySoft,
                      borderRadius: BorderRadius.circular(AppDimens.rButton),
                      child: InkWell(
                        onTap: widget.isBusy ? null : widget.onGalleryTap,
                        borderRadius: BorderRadius.circular(AppDimens.rButton),
                        child: Container(
                          height: 48,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimens.s16,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              AppDimens.rButton,
                            ),
                            border: Border.all(color: harvest.border, width: 1),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget.isBusy)
                                SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: accentGold,
                                  ),
                                )
                              else
                                Icon(
                                  Icons.photo_library_outlined,
                                  color: accentGold,
                                  size: 18,
                                ),
                              const SizedBox(width: AppDimens.s4 + 2),
                              Text(
                                widget.isBusy ? 'Memproses...' : 'Buka Galeri',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: textInk,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Decorative cluster of 3 outlined bananas gently floating with staggered
/// vertical bobbing and rotation — no container box, non-interactive.
class _FloatingBananasCluster extends StatelessWidget {
  const _FloatingBananasCluster({
    required this.animation,
    required this.strokeColor,
    required this.yellowFill,
    required this.greenFill,
    required this.brownFill,
  });

  final Animation<double> animation;
  final Color strokeColor;
  final Color yellowFill;
  final Color greenFill;
  final Color brownFill;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: 98,
        height: 98,
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, _) {
            final angle = animation.value * 2 * math.pi;

            final dy1 = math.sin(angle) * 5.0;
            final rot1 = -0.14 + math.cos(angle) * 0.06;

            final dy2 = math.sin(angle + 2.1) * 4.5;
            final rot2 = 0.24 + math.sin(angle + 1.2) * 0.07;

            final dy3 = math.sin(angle + 4.2) * 4.0;
            final rot3 = -0.36 + math.cos(angle + 2.4) * 0.06;

            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: 4,
                  top: 4 + dy3,
                  child: Transform.rotate(
                    angle: rot3,
                    child: CustomPaint(
                      size: const Size.square(36),
                      painter: _OutlinedBananaPainter(
                        fillColor: brownFill,
                        strokeColor: strokeColor,
                        strokeWidth: 2.0,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 2,
                  bottom: 6 + dy2,
                  child: Transform.rotate(
                    angle: rot2,
                    child: CustomPaint(
                      size: const Size.square(44),
                      painter: _OutlinedBananaPainter(
                        fillColor: greenFill,
                        strokeColor: strokeColor,
                        strokeWidth: 2.1,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 22,
                  top: 20 + dy1,
                  child: Transform.rotate(
                    angle: rot1,
                    child: CustomPaint(
                      size: const Size.square(56),
                      painter: _OutlinedBananaPainter(
                        fillColor: yellowFill,
                        strokeColor: strokeColor,
                        strokeWidth: 2.3,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _OutlinedBananaPainter extends CustomPainter {
  const _OutlinedBananaPainter({
    required this.fillColor,
    required this.strokeColor,
    this.strokeWidth = 2.2,
  });

  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bananaPath = Path()
      ..moveTo(w * 0.72, h * 0.16)
      ..lineTo(w * 0.78, h * 0.11)
      ..lineTo(w * 0.84, h * 0.16)
      ..lineTo(w * 0.79, h * 0.24)
      ..cubicTo(w * 0.86, h * 0.56, w * 0.62, h * 0.86, w * 0.18, h * 0.80)
      ..cubicTo(w * 0.13, h * 0.79, w * 0.12, h * 0.72, w * 0.17, h * 0.69)
      ..cubicTo(w * 0.48, h * 0.69, w * 0.68, h * 0.48, w * 0.67, h * 0.24)
      ..close();

    canvas.drawPath(
      bananaPath,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      bananaPath,
      Paint()
        ..color = strokeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );

    final ridgePath = Path()
      ..moveTo(w * 0.67, h * 0.34)
      ..quadraticBezierTo(w * 0.59, h * 0.61, w * 0.28, h * 0.73);
    canvas.drawPath(
      ridgePath,
      Paint()
        ..color = strokeColor.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth * 0.65
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_OutlinedBananaPainter oldDelegate) =>
      oldDelegate.fillColor != fillColor ||
      oldDelegate.strokeColor != strokeColor ||
      oldDelegate.strokeWidth != strokeWidth;
}
