import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/report_item.dart';
import 'status_badge.dart';

class ReportCardTile extends StatelessWidget {
  final ReportItem report;
  final VoidCallback onTap;
  final bool showRoom;

  const ReportCardTile({super.key, required this.report, required this.onTap, this.showRoom = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(color: AppColors.primaryBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(report.icon, color: AppColors.primaryBlue, size: 28),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(report.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textPrimary)),
                  const SizedBox(height: 3),
                  Text(showRoom ? report.fullLocation : '${report.building} - ${report.floor}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(height: 2),
                  Text(report.date, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            ),
            StatusBadge(status: report.status),
          ],
        ),
      ),
    );
  }
}
