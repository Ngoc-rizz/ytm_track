import 'package:flutter/material.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.value,
    required this.percent,
    required this.label,
    required this.icon,
  });

  final String value;
  final String percent;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isPositive = percent.startsWith('+');
    Color percentColor = isPositive
        ? AppColors.strongCyan
        : Colors.redAccent.withValues(alpha: 0.9);
    if (percent == '+0%' || percent == '0%') percentColor = AppColors.icyBlue;

    return SizedBox(
      height: 76,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          children: [
            Positioned(
              bottom: 5,
              right: 5,
              child: Icon(
                icon,
                size: 56,
                color: Colors.white.withValues(alpha: 0.2),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 8.0,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.cardSurface.withValues(alpha: 0.75),
                    AppColors.cardSurface.withValues(alpha: 0.55),
                    AppColors.inkBlack.withValues(alpha: 0.45),
                  ],
                  stops: const [0.0, 0.6, 1.0],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.icyBlue.withValues(alpha: 0.22),
                  width: 1.0,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    textBaseline: TextBaseline.alphabetic,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    children: [
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: AppColors.strongCyan.withValues(
                                alpha: 0.9,
                              ),
                              blurRadius: 2,
                            ),
                            Shadow(
                              color: AppColors.strongCyan.withValues(
                                alpha: 0.7,
                              ),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                      ),
                      if (percent.isNotEmpty) ...[
                        const SizedBox(width: 4),
                        Text(
                          percent,
                          style: TextStyle(
                            fontSize: 10,
                            color: percentColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.icyBlue.withValues(alpha: 0.7),
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
