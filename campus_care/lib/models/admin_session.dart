import 'report_item.dart';

class AdminSession {
  static String name = '';
  static String email = '';
  static String phone = '';
  
  static int get managedCount {
    return globalReports.length;
  }
}
