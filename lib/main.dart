import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'models/pengajuan_model.dart';
import 'navigation/app_routes.dart';

void main() => runApp(
  ChangeNotifierProvider(
    create: (_) => PengajuanModel(),
    child: const NusantaraMobileApp(),
  ),
);

class NusantaraMobileApp extends StatelessWidget {
  const NusantaraMobileApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Nusantara Cerdas Mobile',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff27664d)),
      scaffoldBackgroundColor: const Color(0xfff6f7f4),
    ),
    initialRoute: AppRoutes.beranda,
    routes: AppRoutes.daftarRoute(),
    onGenerateRoute: AppRoutes.bentukRoute,
    onUnknownRoute: AppRoutes.routeTidakDikenal,
  );
}
