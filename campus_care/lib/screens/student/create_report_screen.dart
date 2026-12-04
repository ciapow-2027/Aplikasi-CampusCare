import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../../theme/app_colors.dart';
import '../../models/report_item.dart';

class CreateReportScreen extends StatefulWidget {
  const CreateReportScreen({super.key});

  @override
  State<CreateReportScreen> createState() => _CreateReportScreenState();
}

class _CreateReportScreenState extends State<CreateReportScreen> {
  final TextEditingController _fasilitasController = TextEditingController();
  final TextEditingController _lokasiController = TextEditingController();
  final TextEditingController _ruanganController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();

  String _selectedKategori = 'Kerusakan Ringan';
  PlatformFile? _pickedFile;

  Future<void> _pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'png'],
      );

      if (result != null) {
        setState(() {
          _pickedFile = result.files.first;
        });
      }
    } catch (e) {
      debugPrint("Gagal memilih file: $e");
    }
  }

  @override
  void dispose() {
    _fasilitasController.dispose();
    _lokasiController.dispose();
    _ruanganController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Buat Laporan',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primaryBlue,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upload Foto Kerusakan',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: _pickFile,
              child: Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.camera_alt_outlined, size: 36, color: AppColors.primaryBlue),
                    const SizedBox(height: 8),
                    Text(
                      _pickedFile?.name ?? 'Tap untuk menambahkan foto / dokumen',
                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            _buildTextField(
              label: 'Nama Fasilitas *',
              hint: 'Contoh: AC, Kursi, Proyektor',
              controller: _fasilitasController,
            ),
            const SizedBox(height: 14),

            _buildTextField(
              label: 'Lokasi Gedung *',
              hint: 'Contoh: Gedung A',
              controller: _lokasiController,
            ),
            const SizedBox(height: 14),

            _buildTextField(
              label: 'Nomor Ruangan *',
              hint: 'Contoh: Ruang 201',
              controller: _ruanganController,
            ),
            const SizedBox(height: 14),

            const Text(
              'Kategori Kerusakan *',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedKategori,
                  isExpanded: true,
                  items: <String>['Kerusakan Ringan', 'Kerusakan Sedang', 'Kerusakan Berat']
                      .map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value, style: const TextStyle(fontSize: 14)),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedKategori = newValue!;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 14),

            _buildTextField(
              label: 'Deskripsi Kerusakan *',
              hint: 'Jelaskan detail kerusakan...',
              controller: _deskripsiController,
              maxLines: 3,
            ),
            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (_fasilitasController.text.isEmpty ||
                      _lokasiController.text.isEmpty ||
                      _ruanganController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Semua kolom bertanda * wajib diisi!')),
                    );
                    return;
                  }


                  final laporanBaru = ReportItem(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: _fasilitasController.text,
                    building: _lokasiController.text,
                    floor: 'Lantai 1',
                    room: _ruanganController.text,
                    category: _selectedKategori,
                    description: _deskripsiController.text,
                    date: 'Hari Ini',
                    time: TimeOfDay.now().format(context),
                    icon: Icons.build,
                    status: ReportStatus.menunggu,
                  );

                  globalReports.insert(0, laporanBaru);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Laporan berhasil dikirim!')),
                  );

                  Navigator.pop(context, true);
                },
                child: const Text(
                  'Kirim Laporan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
        ),
      ],
    );
  }
}
