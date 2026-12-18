import 'package:material_ui/material_ui.dart';

import '../pages/app_pages.dart';
import 'app_routes.dart';

class KerangkaNavigasi extends StatefulWidget {
  const KerangkaNavigasi({super.key});
  @override
  State<KerangkaNavigasi> createState() => _KerangkaNavigasiState();
}

class _KerangkaNavigasiState extends State<KerangkaNavigasi> {
  int index = 0;
  final pages = const [
    LayananPage(),
    WargaPage(),
    ChatPage(),
    PetaPage(),
    StatistikPage(),
  ];
  static const labels = ['Layanan', 'Warga', 'Tanya', 'Lokasi', 'Statistik'];
  static const icons = [
    Icons.grid_view,
    Icons.people,
    Icons.chat_bubble_outline,
    Icons.map_outlined,
    Icons.bar_chart,
  ];
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final wide = box.maxWidth >= 600;
      return Scaffold(
        appBar: AppBar(title: Text('Nusantara Cerdas • ${labels[index]}')),
        body: Row(
          children: [
            if (wide)
              NavigationRail(
                selectedIndex: index,
                labelType: NavigationRailLabelType.all,
                onDestinationSelected: (i) => setState(() => index = i),
                destinations: List.generate(
                  labels.length,
                  (i) => NavigationRailDestination(
                    icon: Icon(icons[i]),
                    selectedIcon: Icon(icons[i]),
                    label: Text(labels[i]),
                  ),
                ),
              ),
            Expanded(
              child: IndexedStack(index: index, children: pages),
            ),
          ],
        ),
        floatingActionButton: index == 1
            ? FloatingActionButton(
                tooltip: 'Pengajuan baru',
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.detailForm,
                  arguments: 'Administrasi',
                ),
                child: const Icon(Icons.add),
              )
            : null,
        bottomNavigationBar: wide
            ? null
            : NavigationBar(
                selectedIndex: index,
                onDestinationSelected: (i) => setState(() => index = i),
                destinations: List.generate(
                  labels.length,
                  (i) => NavigationDestination(
                    icon: Icon(icons[i]),
                    selectedIcon: Icon(icons[i]),
                    label: labels[i],
                  ),
                ),
              ),
      );
    },
  );
}
