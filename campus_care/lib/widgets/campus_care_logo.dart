import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CampusCareLogo extends StatelessWidget {
  final double? width;
  final double? height;
  final bool isAdmin;
  final bool showSubtitle;

  const CampusCareLogo({
    super.key,
    this.width,
    this.height,
    this.isAdmin = false,
    this.showSubtitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/logo_campuscare.png',
          width: 250,
          height: 250,
          fit: BoxFit.contain,
        ),
        
        if (showSubtitle) ...[
          const SizedBox(height: 12),
          if (isAdmin)
            const Text(
              'Admin CampusCare',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryGreen,
              ),
            )
          else
            const Text(
              'Peduli Kampus, Lapor Sekarang',
              style: TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ],
    );
  }
}
