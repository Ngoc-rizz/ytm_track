import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';
import '../../data/models/radial_period_data.dart';

class ListeningClockCard extends StatelessWidget {
  const ListeningClockCard({
    super.key,
    required this.title,
    required this.hourlyData,
    required this.currentPeriod,
    required this.isToday,
  });

  final String title;
  final Map<int, num> hourlyData;
  final String currentPeriod;
  final bool isToday;

  int _getPeriodMultiplier(String period) {
    switch (period) {
      case 'day':
        return 1;
      case 'week':
        return 7;
      case 'month':
        return 30;
      case 'year':
        return 365;
      case 'lifetime':
        return 365 * 3;
      default:
        return 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    double lateNight = 0;
    double morning = 0;
    double afternoon = 0;
    double evening = 0;
    double night = 0;

    hourlyData.forEach((hour, val) {
      double value = val.toDouble();
      if (hour >= 0 && hour < 6) {
        lateNight += value;
      } else if (hour >= 6 && hour < 12) {
        morning += value;
      } else if (hour >= 12 && hour < 16) {
        afternoon += value;
      } else if (hour >= 16 && hour < 20) {
        evening += value;
      } else if (hour >= 20 && hour < 24) {
        night += value;
      }
    });

    final int multiplier = _getPeriodMultiplier(currentPeriod);

    final periods = [
      RadialPeriodData(
        '8PM - 12AM',
        night,
        const Color(0xFFF1F7F6),
        '100%',
        (240 * multiplier).toDouble(),
        20,
        24,
      ),
      RadialPeriodData(
        '4PM - 8PM',
        evening,
        const Color(0xFFAAC8C4),
        '84%',
        (240 * multiplier).toDouble(),
        16,
        20,
      ),
      RadialPeriodData(
        '12PM - 4PM',
        afternoon,
        const Color(0xFF3CBF9C),
        '68%',
        (240 * multiplier).toDouble(),
        12,
        16,
      ),
      RadialPeriodData(
        '6AM - 12PM',
        morning,
        const Color(0xFF13D97B),
        '52%',
        (360 * multiplier).toDouble(),
        6,
        12,
      ),
      RadialPeriodData(
        '12AM - 6AM',
        lateNight,
        const Color(0xFF003221),
        '36%',
        (360 * multiplier).toDouble(),
        0,
        6,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Container(
        padding: const EdgeInsets.all(18.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.azureMist.withValues(alpha: 0.05),
              AppColors.cardSurface.withValues(alpha: 0.15),
              AppColors.inkBlack.withValues(alpha: 0.4),
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
          border: Border.all(
            color: AppColors.icyBlue.withValues(alpha: 0.12),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4.0, bottom: 16.0),
              child: Text(
                title.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  shadows: [
                    Shadow(
                      color: AppColors.strongCyan.withValues(alpha: 0.8),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                SizedBox(
                  height: 150,
                  width: 150,
                  child: SfRadialGauge(
                    axes: periods.map((data) {
                      final double computedMax = data.value > data.maxMinutes
                          ? data.value.toDouble()
                          : data.maxMinutes.toDouble();
                      print(
                        'value=${data.value}, max=$computedMax, radius=${data.radiusValue}',
                      );
                      return RadialAxis(
                        minimum: 0,
                        maximum: computedMax,
                        showLabels: false,
                        showTicks: false,
                        startAngle: 270,
                        endAngle: 270,
                        radiusFactor:
                            double.parse(data.radiusValue.replaceAll('%', '')) /
                            100,

                        axisLineStyle: AxisLineStyle(
                          thickness: 11,
                          color: Color.lerp(
                            AppColors.inkBlack,
                            data.color,
                            0.15,
                          )!,
                        ),
                        pointers: <GaugePointer>[
                          RangePointer(
                            value: data.value.toDouble(),
                            width: 11,
                            cornerStyle: CornerStyle.bothFlat,
                            color: data.color,
                            enableAnimation: true,
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: periods.map((data) {
                      final currentHour = DateTime.now().hour;

                      final bool isActive = (currentPeriod == 'day' && isToday)
                          ? (currentHour >= data.startHour &&
                                currentHour < data.endHour)
                          : data.value > 0;
                      final iconData = switch (data.startHour) {
                        20 => Icons.nights_stay_rounded,
                        16 => Icons.wb_twilight_rounded,
                        12 => Icons.wb_sunny_rounded,
                        6 => Icons.wb_sunny_outlined,
                        _ => Icons.bedtime_rounded,
                      };
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: isActive
                                    ? data.color
                                    : data.color.withValues(alpha: 0.3),
                                shape: BoxShape.circle,
                                boxShadow: isActive
                                    ? [
                                        BoxShadow(
                                          color: data.color.withValues(
                                            alpha: 0.7,
                                          ),
                                          blurRadius: 6,
                                          spreadRadius: 1,
                                        ),
                                      ]
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              iconData,
                              size: isActive ? 16 : 12,
                              color: isActive
                                  ? AppColors.azureMist
                                  : AppColors.azureMist.withValues(alpha: 0.3),
                              shadows: isActive
                                  ? [
                                      Shadow(
                                        color: AppColors.strongCyan.withValues(
                                          alpha: 0.7,
                                        ),
                                        blurRadius: 6.0,
                                      ),
                                    ]
                                  : null,
                            ),
                            Expanded(
                              child: Text(
                                data.label,
                                style: TextStyle(
                                  color: isActive
                                      ? AppColors.azureMist
                                      : AppColors.azureMist.withValues(
                                          alpha: 0.3,
                                        ),
                                  fontSize: isActive ? 12 : 10,
                                  fontWeight: isActive
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  shadows: isActive
                                      ? [
                                          Shadow(
                                            color: AppColors.strongCyan
                                                .withValues(alpha: 0.7),
                                            blurRadius: 6.0,
                                          ),
                                        ]
                                      : null,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
