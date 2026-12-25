import 'package:digital_museum/state/app_state.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:flutter/material.dart';

class LanguageButton extends StatelessWidget {
  final AppLanguage currentLanguage;
  final ValueChanged<AppLanguage> onLanguageChanged;

  const LanguageButton({
    super.key,
    required this.currentLanguage,
    required this.onLanguageChanged,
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
        mainAxisSize: MainAxisSize.min,
        children: [
          OptionTab(lang: AppLanguage.en, label: 'EN', currentLanguage: currentLanguage, onTap: onLanguageChanged),
          OptionTab(lang: AppLanguage.km, label: 'KH', currentLanguage: currentLanguage, onTap: onLanguageChanged),
          OptionTab(lang: AppLanguage.fr, label: 'FR', currentLanguage: currentLanguage, onTap: onLanguageChanged),
        ],
      ),
    );
  }
}

class OptionTab extends StatelessWidget {
  final AppLanguage lang;
  final String label;
  final AppLanguage currentLanguage;
  final ValueChanged<AppLanguage> onTap;

  const OptionTab({
    super.key,
    required this.lang,
    required this.label,
    required this.currentLanguage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = lang == currentLanguage;

    return GestureDetector(
      onTap: () => onTap(lang),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.panelBackground : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.secondaryText,
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
