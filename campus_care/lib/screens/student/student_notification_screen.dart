import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/report_item.dart';

class StudentNotificationScreen extends StatelessWidget {
  const StudentNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi')),
      body: globalNotifications.isEmpty
          ? const Center(
              child: Text(
                'Belum ada notifikasi baru',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: globalNotifications.length,
              itemBuilder: (context, index) {
                final notifText = globalNotifications[index];
                
                // Menentukan judul notifikasi secara dinamis berdasarkan isi pesan
                String title = 'Pemberitahuan Laporan';
                Color iconColor = AppColors.primaryBlue;
                Color bgColor = AppColors.statusDiprosesBg;
                
                if (notifText.contains('selesai')) {
                  title = 'Laporan Selesai';
                  iconColor = AppColors.primaryGreen;
                  bgColor = AppColors.statusSelesaiBg;
                } else if (notifText.contains('diproses')) {
                  title = 'Laporan Diproses';
                  iconColor = AppColors.primaryBlue;
                  bgColor = AppColors.statusDiprosesBg;
                }

                // Waktu nyata (dinamis) saat halaman/notifikasi dimuat
                final String timeNow = TimeOfDay.now().format(context);

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: bgColor,
                        child: Icon(Icons.notifications, color: iconColor),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Judul dinamis sesuai status laporan
                            Text(
                              title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              notifText,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Hari ini, $timeNow',
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
