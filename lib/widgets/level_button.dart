import 'package:digital_museum/theme/app_theme.dart';
import 'package:flutter/material.dart';

class LevelButton extends StatelessWidget {
  final int choosenLevel;
  final ValueChanged<int> onLevelChanged;

  const LevelButton({
    super.key,
    required this.choosenLevel,
    required this.onLevelChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        spacing: 6,
        mainAxisSize: MainAxisSize.min,
        children: [
          LevelTab(
            curLevel: 1,
            onLevelChange: onLevelChanged,
            choosenLevel: choosenLevel,
          ),
          LevelTab(
            curLevel: 2,
            onLevelChange: onLevelChanged,
            choosenLevel: choosenLevel,
          ),
          LevelTab(
            curLevel: 3,
            onLevelChange: onLevelChanged,
            choosenLevel: choosenLevel,
          ),
        ],
      ),
    );
  }
}

class LevelTab extends StatelessWidget {
  final int curLevel;
  final ValueChanged<int> onLevelChange;
  final int choosenLevel;

  const LevelTab({
    super.key,
    required this.curLevel,
    required this.onLevelChange,
    required this.choosenLevel,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = curLevel == choosenLevel;

    return GestureDetector(
      onTap: () => onLevelChange(curLevel),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          curLevel.toString(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.accent,
          ),
        ),
      ),
    );
  }
}
