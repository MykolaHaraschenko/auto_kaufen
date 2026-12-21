import 'dart:math' as math;

import 'package:app/domain/models/price_point.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/core/theme/price_colors.dart';
import 'package:app/utils/formatters.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

/// «Preisverlauf» step line. x = days since the first point.
class PriceHistoryChart extends StatelessWidget {
  const PriceHistoryChart({required this.history, super.key});

  /// Oldest first, at least 2 points.
  final List<PricePoint> history;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final first = history.first.date;
    final last = history.last.date;
    final spanDays = math.max(1, last.difference(first).inDays);

    double x(DateTime d) => d.difference(first).inHours / 24;

    final prices = history.map((p) => p.priceEur);
    final minPrice = prices.reduce(math.min).toDouble();
    final maxPrice = prices.reduce(math.max).toDouble();
    // Some air above and below; a flat line sits in the middle.
    final pad = math.max(200, (maxPrice - minPrice) * 0.2).toDouble();
    final minY = minPrice - pad;
    final maxY = maxPrice + pad;
    final yInterval = (maxY - minY) / 3;

    final labelStyle = theme.textTheme.labelSmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(
                l10n.priceHistory,
                style: theme.textTheme.titleMedium,
              ),
            ),
            Text(
              l10n.lastDays(spanDays),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 180,
          child: Semantics(
            label: l10n.priceHistory,
            value: [
              l10n.chartTooltip(
                Formatters.dayMonth(first),
                Formatters.price(history.first.priceEur),
              ),
              l10n.chartTooltip(
                l10n.today,
                Formatters.price(history.last.priceEur),
              ),
            ].join(', '),
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: spanDays.toDouble(),
                minY: minY,
                maxY: maxY,
                gridData: FlGridData(
                  drawVerticalLine: false,
                  horizontalInterval: yInterval,
                  getDrawingHorizontalLine: (_) => FlLine(
                    color: scheme.outlineVariant,
                    strokeWidth: 1,
                    dashArray: [4, 4],
                  ),
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      // «26.880 €» on one line at any text size.
                      reservedSize: MediaQuery.textScalerOf(context).scale(66),
                      interval: yInterval,
                      getTitlesWidget: (value, meta) {
                        if (value == meta.min || value == meta.max) {
                          return const SizedBox.shrink();
                        }
                        return SideTitleWidget(
                          meta: meta,
                          child: Text(
                            Formatters.price(value.round()),
                            style: labelStyle,
                            maxLines: 1,
                            softWrap: false,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      interval: spanDays.toDouble(),
                      getTitlesWidget: (value, meta) => SideTitleWidget(
                        meta: meta,
                        // Keeps «Heute» inside the card.
                        fitInside: SideTitleFitInsideData.fromTitleMeta(
                          meta,
                          distanceFromEdge: 0,
                        ),
                        child: Text(
                          value == 0 ? Formatters.dayMonth(first) : l10n.today,
                          style: labelStyle,
                        ),
                      ),
                    ),
                  ),
                ),
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (_) => scheme.inverseSurface,
                    fitInsideHorizontally: true,
                    fitInsideVertically: true,
                    getTooltipItems: (spots) => [
                      for (final s in spots)
                        LineTooltipItem(
                          l10n.chartTooltip(
                            Formatters.dayMonth(
                              first.add(Duration(hours: (s.x * 24).round())),
                            ),
                            Formatters.price(s.y.round()),
                          ),
                          theme.textTheme.labelMedium!.copyWith(
                            color: scheme.onInverseSurface,
                          ),
                        ),
                    ],
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    isStepLineChart: true,
                    color: scheme.onSurface,
                    barWidth: 2.5,
                    // Only today's price has a dot.
                    dotData: FlDotData(
                      checkToShowDot: (spot, bar) => spot == bar.spots.last,
                      getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                        radius: 5,
                        color: context.priceColors.drop,
                        strokeWidth: 2,
                        strokeColor: scheme.surfaceContainerLowest,
                      ),
                    ),
                    spots: [
                      for (final p in history)
                        FlSpot(x(p.date), p.priceEur.toDouble()),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
    return Card(
      child: Padding(padding: const EdgeInsets.all(16), child: content),
    );
  }
}
