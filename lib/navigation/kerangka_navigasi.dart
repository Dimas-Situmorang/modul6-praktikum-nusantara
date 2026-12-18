import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/state_model.dart';
import '../pages/app_pages.dart';
import 'app_routes.dart';

class KerangkaNavigasi extends StatefulWidget {
  const KerangkaNavigasi({super.key});
  @override
  State<KerangkaNavigasi> createState() => _KerangkaNavigasiState();
}

class _KerangkaNavigasiState extends State<KerangkaNavigasi> {
  int _index = 0;
  final _halaman = const [BerandaPage(), LayananPage(), WargaPage()];

  void _pilihTujuan(int index) => setState(() => _index = index);

  void _pilihMenuSamping(String route) {
    Navigator.pop(context);
    if (route == 'utama') {
      _pilihTujuan(0);
    } else {
      Navigator.pushNamed(context, route);
    }
  }

  NavigationDestination _destination(
    IconData icon,
    IconData selected,
    String label,
  ) => NavigationDestination(
    icon: icon == Icons.people_outline
        ? BlocSelector<PengajuanCubit, List<String>, int>(
            selector: (items) => items.length,
            builder: (context, count) => Badge(
              isLabelVisible: count > 0,
              label: Text(count.toString()),
              child: Icon(icon),
            ),
          )
        : Icon(icon),
    selectedIcon: Icon(selected),
    label: label,
  );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final lebar = constraints.maxWidth >= 600;
        return Scaffold(
          appBar: AppBar(title: const Text('Nusantara Cerdas')),
          drawer: NavigationDrawer(
            selectedIndex: _index,
            onDestinationSelected: (value) {
              Navigator.pop(context);
              _pilihTujuan(value);
            },
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(28, 16, 16, 10),
                child: Text(
                  'Layanan Warga',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              NavigationDrawerDestination(
                icon: const Icon(Icons.home_outlined),
                label: const Text('Beranda'),
              ),
              NavigationDrawerDestination(
                icon: const Icon(Icons.grid_view_outlined),
                label: const Text('Layanan'),
              ),
              NavigationDrawerDestination(
                icon: const Icon(Icons.people_outline),
                label: const Text('Warga'),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(28, 20, 16, 8),
                child: Text('Menu pendukung'),
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Pengaturan Kota'),
                onTap: () => _pilihMenuSamping(AppRoutes.pengaturan),
              ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Tentang Aplikasi'),
                onTap: () => _pilihMenuSamping(AppRoutes.tentang),
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Keluar'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Anda telah keluar dari sesi contoh.'),
                    ),
                  );
                },
              ),
            ],
          ),
          body: Row(
            children: [
              if (lebar)
                NavigationRail(
                  selectedIndex: _index,
                  onDestinationSelected: _pilihTujuan,
                  labelType: NavigationRailLabelType.all,
                  destinations: [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Beranda'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.grid_view_outlined),
                      selectedIcon: Icon(Icons.grid_view),
                      label: Text('Layanan'),
                    ),
                    NavigationRailDestination(
                      icon: BlocSelector<PengajuanCubit, List<String>, int>(
                        selector: (items) => items.length,
                        builder: (context, count) => Badge(
                          isLabelVisible: count > 0,
                          label: Text('$count'),
                          child: const Icon(Icons.people_outline),
                        ),
                      ),
                      selectedIcon:
                          BlocSelector<PengajuanCubit, List<String>, int>(
                            selector: (items) => items.length,
                            builder: (context, count) => Badge(
                              isLabelVisible: count > 0,
                              label: Text('$count'),
                              child: const Icon(Icons.people),
                            ),
                          ),
                      label: const Text('Warga'),
                    ),
                  ],
                ),
              Expanded(
                child: IndexedStack(index: _index, children: _halaman),
              ),
            ],
          ),
          bottomNavigationBar: lebar
              ? null
              : NavigationBar(
                  selectedIndex: _index,
                  onDestinationSelected: _pilihTujuan,
                  destinations: [
                    _destination(Icons.home_outlined, Icons.home, 'Beranda'),
                    _destination(
                      Icons.grid_view_outlined,
                      Icons.grid_view,
                      'Layanan',
                    ),
                    _destination(Icons.people_outline, Icons.people, 'Warga'),
                  ],
                ),
        );
      },
    );
  }
}
