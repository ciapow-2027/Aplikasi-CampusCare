import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/report_item.dart';
import '../../widgets/report_card_tile.dart';
import 'admin_detail_report_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  final VoidCallback onRefresh;
  final VoidCallback onSeeAll;

  const AdminDashboardScreen({super.key, required this.onRefresh, required this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    final total = globalReports.length;
    final menunggu = globalReports.where((r) => r.status == ReportStatus.menunggu).length;
    final diproses = globalReports.where((r) => r.status == ReportStatus.diproses).length;
    final selesai = globalReports.where((r) => r.status == ReportStatus.selesai).length;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Dashboard', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
                  child: const Row(
                    children: [
                      Icon(Icons.admin_panel_settings, size: 16, color: AppColors.primaryGreen),
                      SizedBox(width: 6),
                      Text('Admin', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.7,
              children: [
                _AdminStatCard(icon: Icons.assignment, color: AppColors.primaryBlue, label: 'Total Laporan', count: '$total'),
                _AdminStatCard(icon: Icons.hourglass_bottom, color: Colors.orange, label: 'Menunggu', count: '$menunggu'),
                _AdminStatCard(icon: Icons.autorenew, color: AppColors.primaryBlue, label: 'Diproses', count: '$diproses'),
                _AdminStatCard(icon: Icons.check_circle, color: AppColors.primaryGreen, label: 'Selesai', count: '$selesai'),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Laporan Terbaru', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                GestureDetector(
                  onTap: onSeeAll,
                  child: const Text('Lihat Semua >', style: TextStyle(fontSize: 13, color: AppColors.primaryGreen, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...globalReports.take(3).map((report) => ReportCardTile(
                  report: report,
                  onTap: () async {
                    await Navigator.push(context, MaterialPageRoute(builder: (_) => AdminDetailReportScreen(report: report)));
                    onRefresh();
                  },
                )),
          ],
        ),
      ),
    );
  }
}

class _AdminStatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String count;

  const _AdminStatCard({required this.icon, required this.color, required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min, // Mencegah Column meregang berlebihan
              children: [
                Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                Text(count, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
