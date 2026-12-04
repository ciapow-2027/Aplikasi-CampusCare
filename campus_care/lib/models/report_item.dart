import 'package:flutter/material.dart';

enum ReportStatus { menunggu, diproses, selesai }

class ReportItem {
  final String id;
  final String title;
  final String building;
  final String floor;
  final String room;
  final String category;
  final String description;
  final String date;
  final String time;
  final IconData icon;
  ReportStatus status;

  ReportItem({
    required this.id,
    required this.title,
    required this.building,
    required this.floor,
    required this.room,
    required this.category,
    required this.description,
    required this.date,
    required this.time,
    required this.icon,
    required this.status,
  });

  String get fullLocation {
    if (room.isEmpty) return '$building - $floor';
    return '$building - $floor, Ruang $room';
  }
}

List<ReportItem> globalReports = [
  ReportItem(
    id: '1',
    title: 'AC tidak dingin',
    building: 'Gedung A',
    floor: 'Lantai 2',
    room: '201',
    category: 'Pendingin Ruangan',
    description: 'AC di ruang 201 tidak dingin dan mengeluarkan suara aneh saat dinyalakan.',
    date: '12 Mei 2025',
    time: '10:24',
    icon: Icons.ac_unit,
    status: ReportStatus.diproses,
  ),
  ReportItem(
    id: '2',
    title: 'Kursi patah',
    building: 'Gedung B',
    floor: 'Lantai 1',
    room: '102',
    category: 'Furnitur',
    description: 'Sandaran kursi kuliah patah pada bagian baut penyangga sebelah kanan.',
    date: '10 Mei 2025',
    time: '14:15',
    icon: Icons.chair_alt,
    status: ReportStatus.menunggu,
  ),
];

List<String> globalNotifications = [
  'Laporan "AC tidak dingin" kini sedang diproses oleh admin.',
];
