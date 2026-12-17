import 'package:flutter/material.dart';
import '../models/layanan.dart';
import '../pages/app_pages.dart';
import 'kerangka_navigasi.dart';

class AppRoutes {
  static const beranda = '/';
  static const detail = '/layanan/detail';
  static const riwayat = '/warga/riwayat';
  static const pengaturan = '/pengaturan';
  static const tentang = '/tentang';
  static const tidakDikenal = '/route-tidak-dikenal';

  static Map<String, WidgetBuilder> daftarRoute() => {
        beranda: (_) => const KerangkaNavigasi(),
        riwayat: (_) => const RiwayatPage(),
        pengaturan: (_) => const HalamanInfo(judul: 'Pengaturan Kota'),
        tentang: (_) => const HalamanInfo(judul: 'Tentang Aplikasi'),
      };

  static Route<dynamic>? bentukRoute(RouteSettings settings) {
    if (settings.name == detail) {
      final item = settings.arguments;
      if (item is Layanan) {
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => DetailLayananPage(layanan: item),
        );
      }
    }
    return null;
  }

  static Route<dynamic> routeTidakDikenal(RouteSettings settings) =>
      MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => HalamanTidakDikenal(route: settings.name ?? ''),
      );
}
