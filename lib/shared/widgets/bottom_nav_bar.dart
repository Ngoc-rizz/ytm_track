import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIdx;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIdx,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavigationItem(Icons.home_outlined, Icons.home, 'Home'),
      _NavigationItem(Icons.analytics_outlined, Icons.analytics, 'Stats'),
      _NavigationItem(Icons.settings_outlined, Icons.settings, 'Settings'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.inkBlack,
        border: Border(
          top: BorderSide(
            color: AppColors.cardSurface,
            width: 0.8,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final isSelected = currentIdx == index;
            final item = items[index];

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(index),
              child: SizedBox(
                width: 75,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedScale(
                      scale: isSelected ? 1.12 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.cardSurface.withValues(alpha: 0.4)
                              : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isSelected ? item.activeIcon : item.icon,
                          color: isSelected
                              ? AppColors.azureMist
                              : AppColors.icyBlue.withValues(alpha: 0.35),
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 0.2,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: isSelected
                            ? AppColors.azureMist
                            : AppColors.icyBlue.withValues(alpha: 0.35),
                      ),
                      child: Text(item.label),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  _NavigationItem(this.icon, this.activeIcon, this.label);
}
