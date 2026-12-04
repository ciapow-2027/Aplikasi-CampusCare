import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/report_item.dart';
import '../../widgets/status_badge.dart';

class StudentDetailReportScreen extends StatelessWidget {
  final ReportItem report;

  const StudentDetailReportScreen({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final bool isProcessed = report.status == ReportStatus.diproses || report.status == ReportStatus.selesai;
    final bool isFinished = report.status == ReportStatus.selesai;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Laporan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(color: AppColors.primaryBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
              child: Icon(report.icon, size: 72, color: AppColors.primaryBlue),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(report.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
                StatusBadge(status: report.status),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Text(report.fullLocation, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Text('${report.date}, ${report.time}', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              ],
            ),
            const Divider(height: 28),
            const Text('Deskripsi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textPrimary)),
            const SizedBox(height: 6),
            Text(report.description, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.4)),
            const SizedBox(height: 24),
            const Text('Status Laporan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textPrimary)),
            const SizedBox(height: 14),
            _TimelineStep(title: 'Laporan dibuat', subtitle: '${report.date}, ${report.time}', isActive: true, isLast: false),
            _TimelineStep(title: 'Sedang diproses', subtitle: isProcessed ? 'Ditindaklanjuti petugas' : 'Menunggu', isActive: isProcessed, isLast: false),
            _TimelineStep(title: 'Selesai', subtitle: isFinished ? 'Perbaikan selesai' : '-', isActive: isFinished, isLast: true),
          ],
        ),
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isActive;
  final bool isLast;

  const _TimelineStep({required this.title, required this.subtitle, required this.isActive, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(color: isActive ? AppColors.primaryBlue : Colors.grey.shade300, shape: BoxShape.circle),
              child: const Icon(Icons.check, size: 14, color: Colors.white),
            ),
            if (!isLast) Container(width: 2, height: 32, color: isActive ? AppColors.primaryBlue : Colors.grey.shade300),
          ],
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isActive ? AppColors.textPrimary : AppColors.textSecondary)),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }
}
