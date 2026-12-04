import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/report_item.dart';

class StatusBadge extends StatelessWidget {
  final ReportStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    String label;
    Color bgColor;
    Color textColor;

    switch (status) {
      case ReportStatus.menunggu:
        label = 'Menunggu';
        bgColor = AppColors.statusMenungguBg;
        textColor = AppColors.statusMenungguText;
        break;
      case ReportStatus.diproses:
        label = 'Diproses';
        bgColor = AppColors.statusDiprosesBg;
        textColor = AppColors.statusDiprosesText;
        break;
      case ReportStatus.selesai:
        label = 'Selesai';
        bgColor = AppColors.statusSelesaiBg;
        textColor = AppColors.statusSelesaiText;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.w700)),
    );
  }
}
