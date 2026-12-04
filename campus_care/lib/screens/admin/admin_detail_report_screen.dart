import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/report_item.dart';
import '../../widgets/status_badge.dart';

class AdminDetailReportScreen extends StatefulWidget {
  final ReportItem report;

  const AdminDetailReportScreen({super.key, required this.report});

  @override
  State<AdminDetailReportScreen> createState() => _AdminDetailReportScreenState();
}

class _AdminDetailReportScreenState extends State<AdminDetailReportScreen> {
  late ReportStatus _selectedStatus;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.report.status;
  }

  @override
  Widget build(BuildContext context) {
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
              decoration: BoxDecoration(color: AppColors.primaryGreen.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
              child: Icon(widget.report.icon, size: 72, color: AppColors.primaryGreen),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(widget.report.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                StatusBadge(status: _selectedStatus),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${widget.report.fullLocation}\n${widget.report.date}, ${widget.report.time}',
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.4),
            ),
            const Divider(height: 28),
            const Text('Deskripsi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 6),
            Text(widget.report.description, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.4)),
            const SizedBox(height: 24),
            const Text('Ubah Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 10),
            Row(
              children: [
                _StatusRadioOption(label: 'Menunggu', value: ReportStatus.menunggu, groupValue: _selectedStatus, onChanged: (val) => setState(() => _selectedStatus = val!)),
                _StatusRadioOption(label: 'Diproses', value: ReportStatus.diproses, groupValue: _selectedStatus, onChanged: (val) => setState(() => _selectedStatus = val!)),
                _StatusRadioOption(label: 'Selesai', value: ReportStatus.selesai, groupValue: _selectedStatus, onChanged: (val) => setState(() => _selectedStatus = val!)),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  widget.report.status = _selectedStatus;
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Status laporan berhasil diperbarui!')));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryGreen, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text('Simpan Perubahan', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusRadioOption extends StatelessWidget {
  final String label;
  final ReportStatus value;
  final ReportStatus groupValue;
  final ValueChanged<ReportStatus?> onChanged;

  const _StatusRadioOption({required this.label, required this.value, required this.groupValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Radio<ReportStatus>(value: value, groupValue: groupValue, activeColor: AppColors.primaryGreen, onChanged: onChanged, visualDensity: VisualDensity.compact),
          Flexible(child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}
