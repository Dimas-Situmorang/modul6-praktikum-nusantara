import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/state_model.dart';
import '../cubit/theme_cubit.dart';
import '../models/layanan.dart';
import '../navigation/app_routes.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text(
        'Selamat datang',
        style: Theme.of(context).textTheme.headlineMedium
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 6),
      const Text('Akses layanan publik dalam satu aplikasi.'),
      const SizedBox(height: 20),
      const Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nusantara Cerdas',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 8),
              Text('Layanan kota yang lebih mudah dijangkau warga.'),
            ],
          ),
        ),
      ),
      const SizedBox(height: 12),
      const Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _Pilar('Smart Governance'),
          _Pilar('Smart Economy'),
          _Pilar('Smart Living'),
          _Pilar('Smart Mobility'),
          _Pilar('Smart Environment'),
          _Pilar('Smart People'),
        ],
      ),
      const SizedBox(height: 18),
      OutlinedButton.icon(
        onPressed: () => Navigator.pushNamed(context, '/route-salah'),
        icon: const Icon(Icons.route_outlined),
        label: const Text('Uji route tidak dikenal'),
      ),
    ],
  );
}

class _Pilar extends StatelessWidget {
  const _Pilar(this.title);
  final String title;
  @override
  Widget build(BuildContext context) => Chip(
    avatar: const Icon(Icons.location_city, size: 17),
    label: Text(title),
  );
}

class LayananPage extends StatelessWidget {
  const LayananPage({super.key});
  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 3,
    child: Column(
      children: [
        const TabBar(
          tabs: [
            Tab(text: 'Perizinan'),
            Tab(text: 'Kesehatan'),
            Tab(text: 'Transportasi'),
          ],
        ),
        Expanded(
          child: TabBarView(
            children: ['Perizinan', 'Kesehatan', 'Transportasi'].map((bidang) {
              final data = layananKota
                  .where((e) => e.bidang == bidang)
                  .toList();
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: data.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) =>
                    _LayananCard(item: data[index]),
              );
            }).toList(),
          ),
        ),
      ],
    ),
  );
}

class _LayananCard extends StatelessWidget {
  const _LayananCard({required this.item});
  final Layanan item;
  @override
  Widget build(BuildContext context) => BlocBuilder<FavoritCubit, Set<String>>(
    builder: (context, favorites) {
      final favorite = favorites.contains(item.nama);
      return Card(
        child: ListTile(
          leading: const CircleAvatar(
            child: Icon(Icons.account_balance_outlined),
          ),
          title: Text(item.nama),
          subtitle: Text(item.dinas),
          trailing: IconButton(
            icon: Icon(
              favorite ? Icons.star : Icons.star_border,
              color: favorite ? Colors.amber.shade800 : null,
            ),
            onPressed: () => context.read<FavoritCubit>().toggle(item.nama),
          ),
          onTap: () async {
            final result = await Navigator.pushNamed(
              context,
              AppRoutes.detail,
              arguments: item,
            );
            if (!context.mounted || result == null) return;
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(result.toString())));
          },
        ),
      );
    },
  );
}

class WargaPage extends StatelessWidget {
  const WargaPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Text(
        'Area Warga',
        style: Theme.of(context).textTheme.headlineSmall
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 12),
      const Card(
        child: ListTile(
          leading: CircleAvatar(child: Icon(Icons.person_outline)),
          title: Text('Dimas Setiawan Situmorang'),
          subtitle: Text('Warga Nusantara'),
        ),
      ),
      BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) => SwitchListTile(
          title: const Text('Mode gelap'),
          value: mode == ThemeMode.dark,
          onChanged: (_) => context.read<ThemeCubit>().toggle(),
        ),
      ),
      const SizedBox(height: 12),
      const Text(
        'Layanan Favorit',
        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
      ),
      BlocBuilder<FavoritCubit, Set<String>>(
        builder: (context, favorites) {
          if (favorites.isEmpty) {
            return const Card(
              child: ListTile(
                leading: Icon(Icons.star_border),
                title: Text('Belum ada layanan favorit'),
              ),
            );
          }
          return Column(
            children: favorites
                .map(
                  (name) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.star, color: Colors.amber),
                      title: Text(name),
                    ),
                  ),
                )
                .toList(),
          );
        },
      ),
      const SizedBox(height: 10),
      BlocBuilder<PengajuanCubit, List<String>>(
        builder: (context, daftar) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Keranjang pengajuan (${daftar.length})',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            ...daftar.map(
              (name) => Card(
                child: ListTile(
                  leading: const Icon(Icons.assignment_outlined),
                  title: Text(name),
                ),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: daftar.isEmpty
                  ? null
                  : () {
                      final jumlah = context.read<PengajuanCubit>().kirimSemua();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '$jumlah pengajuan berhasil dikirim bersamaan.',
                          ),
                        ),
                      );
                    },
              icon: const Icon(Icons.send),
              label: const Text('Kirim semua pengajuan'),
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      FilledButton.icon(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.riwayat),
        icon: const Icon(Icons.history),
        label: const Text('Buka semua riwayat'),
      ),
    ],
  );
}

class DetailLayananPage extends StatefulWidget {
  const DetailLayananPage({super.key, required this.layanan});
  final Layanan layanan;
  @override
  State<DetailLayananPage> createState() => _DetailLayananPageState();
}

class _DetailLayananPageState extends State<DetailLayananPage> {
  bool _mengirim = false;
  Future<void> _ajukan() async {
    setState(() => _mengirim = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    context.read<PengajuanCubit>().tambah(widget.layanan.nama);
    Navigator.pop(
      context,
      'Permohonan ${widget.layanan.nama} telah diajukan.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final layanan = widget.layanan;
    return Scaffold(
      appBar: AppBar(title: const Text('Rincian Layanan')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            layanan.nama,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _InfoRow('Bidang', layanan.bidang),
          _InfoRow('Dinas penanggung jawab', layanan.dinas),
          _InfoRow('Jam operasional', layanan.jam),
          _InfoRow('Keterangan', layanan.keterangan),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: _mengirim ? null : _ajukan,
            icon: _mengirim
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.send_outlined),
            label: Text(_mengirim ? 'Mengirim...' : 'Ajukan Permohonan'),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);
  final String label, value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 4),
        Text(value, style: Theme.of(context).textTheme.bodyLarge),
      ],
    ),
  );
}

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Riwayat Laporan')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Card(
          child: ListTile(
            leading: Icon(Icons.lightbulb_outline),
            title: Text('Perbaikan lampu jalan'),
            subtitle: Text('Dikirim hari ini'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.delete_outline),
            title: Text('Pengangkutan sampah'),
            subtitle: Text('Diproses'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.water_drop_outlined),
            title: Text('Saluran tersumbat'),
            subtitle: Text('Selesai'),
          ),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Form laporan baru siap dibuka.')),
      ),
      child: const Icon(Icons.add),
    ),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    bottomNavigationBar: BottomAppBar(
      shape: const CircularNotchedRectangle(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.home_outlined),
            tooltip: 'Beranda',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            tooltip: 'Cari',
          ),
          const SizedBox(width: 40),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notifikasi',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_outline),
            tooltip: 'Profil',
          ),
        ],
      ),
    ),
  );
}

class HalamanInfo extends StatelessWidget {
  const HalamanInfo({super.key, required this.judul});
  final String judul;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(judul)),
    body: Center(
      child: Text(judul, style: Theme.of(context).textTheme.titleLarge),
    ),
  );
}

class HalamanTidakDikenal extends StatelessWidget {
  const HalamanTidakDikenal({super.key, required this.route});
  final String route;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Route tidak ditemukan')),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.route_outlined, size: 46),
          const SizedBox(height: 10),
          Text('Route $route belum terdaftar'),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.beranda,
              (_) => false,
            ),
            child: const Text('Kembali ke Beranda'),
          ),
        ],
      ),
    ),
  );
}
