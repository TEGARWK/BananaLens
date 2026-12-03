import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/harvest_colors.dart';
import '../../data/models/scan_result.dart';

/// Joined 2-tone Swiss Editorial KPI Metric Bar for BananaLens:
/// `[ Total Pindai | Siap Santap ][ Mentah ]` — connected color blocks with zero gap.
class HomeQuickStatsRow extends StatelessWidget {
  const HomeQuickStatsRow({
    super.key,
    required this.historyAsync,
    this.onStatTap,
  });

  final AsyncValue<List<ScanResult>> historyAsync;
  final ValueChanged<String>? onStatTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final harvest = context.harvest;
    final isDark = theme.brightness == Brightness.dark;

    final items = historyAsync.asData?.value ?? <ScanResult>[];
    final totalScan = items.length;
    final readyCount = items
        .where(
          (e) =>
              e.ripenessLabel == 'ripe' ||
              e.ripenessLabel == 'overripe' ||
              e.ripenessLabel == 'very_ripe',
        )
        .length;
    final unripeCount = items.where((e) => e.ripenessLabel == 'unripe').length;

    final cardBg = theme.colorScheme.surface;
    final ink = theme.colorScheme.onSurface;
    final accent = isDark ? theme.colorScheme.primary : harvest.accent;
    final highlightBg = isDark
        ? harvest.primarySoft
        : theme.colorScheme.primary.withValues(alpha: 0.24);
    final dividerColor = harvest.border;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Ringkasan Pindai',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.s8,
                vertical: 3,
              ),
              decoration: BoxDecoration(
                color: harvest.primarySoft,
                borderRadius: BorderRadius.circular(AppDimens.rPill),
                border: Border.all(color: accent.withValues(alpha: 0.35)),
              ),
              child: Text(
                'Sepanjang waktu',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: accent,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimens.s8),
        Container(
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(AppDimens.rCard),
            border: Border.all(color: accent.withValues(alpha: 0.28), width: 1),
          ),
          clipBehavior: Clip.antiAlias,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Total Pindai — Putih bersih (60%)
                Expanded(
                  child: Material(
                    color: cardBg,
                    child: _MetricCell(
                      value: '$totalScan',
                      label: 'Total Pindai',
                      valueColor: ink,
                      labelColor: harvest.muted,
                      theme: theme,
                      onTap: onStatTap == null ? null : () => onStatTap!('all'),
                    ),
                  ),
                ),
                VerticalDivider(width: 1, thickness: 1, color: dividerColor),
                // 2. Siap Santap — Sorotan Kuning lembut (30%) + angka Kuning Tua (10%)
                Expanded(
                  child: Material(
                    color: highlightBg,
                    child: _MetricCell(
                      value: '$readyCount',
                      label: 'Siap Santap',
                      valueColor: accent,
                      labelColor: ink,
                      theme: theme,
                      onTap: onStatTap == null
                          ? null
                          : () => onStatTap!('ripe'),
                    ),
                  ),
                ),
                VerticalDivider(width: 1, thickness: 1, color: dividerColor),
                // 3. Mentah — Putih bersih (60%)
                Expanded(
                  child: Material(
                    color: cardBg,
                    child: _MetricCell(
                      value: '$unripeCount',
                      label: 'Mentah',
                      valueColor: ink,
                      labelColor: harvest.muted,
                      theme: theme,
                      onTap: onStatTap == null
                          ? null
                          : () => onStatTap!('unripe'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.value,
    required this.label,
    required this.valueColor,
    required this.labelColor,
    required this.theme,
    this.onTap,
  });

  final String value;
  final String label;
  final Color valueColor;
  final Color labelColor;
  final ThemeData theme;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.s12,
        vertical: AppDimens.s12 + 2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: valueColor,
              fontWeight: FontWeight.w800,
              fontSize: 20,
              letterSpacing: -0.5,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: labelColor,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return content;

    return Semantics(
      button: true,
      label: '$label: $value',
      child: InkWell(onTap: onTap, child: content),
    );
  }
}
