import 'package:material_ui/material_ui.dart';

import '../models/pengajuan_model.dart';
import '../pages/app_pages.dart';
import 'kerangka_navigasi.dart';

class AppRoutes {
  static const beranda = '/',
      detailForm = '/formulir',
      detailPengajuan = '/pengajuan/detail';
  static const tidakDikenal = '/route-tidak-dikenal';
  static Map<String, WidgetBuilder> daftarRoute() => {
    beranda: (_) => const KerangkaNavigasi(),
  };
  static Route<dynamic>? bentukRoute(RouteSettings settings) {
    if (settings.name == detailForm && settings.arguments is String) {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => FormulirPage(bidang: settings.arguments! as String),
      );
    }
    if (settings.name == detailPengajuan && settings.arguments is Pengajuan) {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) =>
            DetailPengajuanPage(item: settings.arguments! as Pengajuan),
      );
    }
    return null;
  }

  static Route<dynamic> routeTidakDikenal(RouteSettings settings) =>
      MaterialPageRoute<void>(
        builder: (_) => HalamanTidakDikenal(route: settings.name ?? ''),
      );
}
