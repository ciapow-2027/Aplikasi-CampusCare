import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/report_item.dart';
import '../../models/user_session.dart';
import '../../widgets/report_card_tile.dart';
import 'create_report_screen.dart';
import 'student_detail_report_screen.dart';

class StudentHomeScreen extends StatefulWidget {
  final VoidCallback onRefresh;
  final VoidCallback onSeeAll;

  const StudentHomeScreen({
    super.key,
    required this.onRefresh,
    required this.onSeeAll,
  });

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  @override
  Widget build(BuildContext context) {
    final total = globalReports.length;
    final diproses = globalReports.where((r) => r.status == ReportStatus.diproses).length;
    final selesai = globalReports.where((r) => r.status == ReportStatus.selesai).length;

    String displayName = UserSession.name.isNotEmpty
        ? UserSession.name
        : (UserSession.nim.isNotEmpty ? UserSession.nim : 'Mahasiswa');

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Bagian Header Sapaan & Notifikasi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Halo, $displayName! 👋',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Selamat datang di CampusCare',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Kotak Statistik Ringkasan Laporan
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  _StatBox(
                    icon: Icons.assignment,
                    iconColor: AppColors.primaryBlue,
                    label: 'Total',
                    count: '$total',
                  ),
                  Container(width: 1, height: 40, color: AppColors.border),
                  _StatBox(
                    icon: Icons.autorenew,
                    iconColor: Colors.orange,
                    label: 'Diproses',
                    count: '$diproses',
                  ),
                  Container(width: 1, height: 40, color: AppColors.border),
                  _StatBox(
                    icon: Icons.check_circle,
                    iconColor: AppColors.primaryGreen,
                    label: 'Selesai',
                    count: '$selesai',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Tombol Buat Laporan Baru
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final created = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CreateReportScreen(),
                    ),
                  );
                  if (created == true) {
                    setState(() {});
                    widget.onRefresh();
                  }
                },
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  'Buat Laporan Baru',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Bagian Judul Laporan Terbaru & Tombol Lihat Semua
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Laporan Terbaru',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: widget.onSeeAll,
                  child: const Text(
                    'Lihat Semua >',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Daftar Card Laporan
            globalReports.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(30),
                      child: Text(
                        'Belum ada laporan aktif.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  )
                : Column(
                    children: globalReports.take(3).map((report) {
                      return ReportCardTile(
                        report: report,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StudentDetailReportScreen(
                                report: report,
                              ),
                            ),
                          );
                          setState(() {});
                        },
                      );
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String count;

  const _StatBox({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            count,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
