import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/campus_care_logo.dart';
import 'package:campus_care/screens/student/student_login_screen.dart';
import 'package:campus_care/screens/admin/admin_login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const CampusCareLogo(),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StudentLoginScreen())),
                  icon: const Icon(Icons.person_outline, color: Colors.white),
                  label: const Text('Masuk sebagai Mahasiswa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminLoginScreen())),
                  icon: const Icon(Icons.admin_panel_settings_outlined, color: Colors.white),
                  label: const Text('Masuk sebagai Admin', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryGreen, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
