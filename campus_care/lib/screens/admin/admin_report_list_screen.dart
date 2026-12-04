import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/report_item.dart';
import '../../widgets/report_card_tile.dart';
import 'admin_detail_report_screen.dart';

class AdminReportListScreen extends StatefulWidget {
  final VoidCallback onRefresh;

  const AdminReportListScreen({super.key, required this.onRefresh});

  @override
  State<AdminReportListScreen> createState() => _AdminReportListScreenState();
}

class _AdminReportListScreenState extends State<AdminReportListScreen> {
  String _selectedTab = 'Semua';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filtered = globalReports.where((r) {
      final matchesSearch = r.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          r.fullLocation.toLowerCase().contains(_searchQuery.toLowerCase());

      if (!matchesSearch) return false;

      if (_selectedTab == 'Menunggu') {
        return r.status == ReportStatus.menunggu;
      } else if (_selectedTab == 'Diproses') {
        return r.status == ReportStatus.diproses;
      } else if (_selectedTab == 'Selesai') {
        return r.status == ReportStatus.selesai;
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Semua Laporan')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: 'Cari laporan...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
              ),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['Semua', 'Menunggu', 'Diproses', 'Selesai'].map((tab) {
                  final isSelected = _selectedTab == tab;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(tab),
                      selected: isSelected,
                      selectedColor: AppColors.primaryBlue,
                      labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.textSecondary, fontWeight: FontWeight.w600, fontSize: 12),
                      onSelected: (_) => setState(() => _selectedTab = tab),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final report = filtered[index];
                  return ReportCardTile(
                    report: report,
                    showRoom: true,
                    onTap: () async {
                      await Navigator.push(context, MaterialPageRoute(builder: (_) => AdminDetailReportScreen(report: report)));
                      setState(() {});
                      widget.onRefresh();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
