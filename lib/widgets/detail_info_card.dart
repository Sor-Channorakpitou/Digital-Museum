import 'package:digital_museum/theme/app_theme.dart';
import 'package:flutter/material.dart';

class DetailInfoCard extends StatelessWidget {
  final double? height;
  final Widget child;

  const DetailInfoCard({
    super.key,
    this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }
}
