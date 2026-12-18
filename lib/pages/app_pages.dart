import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../config/map_config.dart';
import '../models/pengajuan_model.dart';
import '../navigation/app_routes.dart';

const bidangLayanan = ['Administrasi', 'Kesehatan', 'Transportasi'];

class LayananPage extends StatelessWidget {
  const LayananPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Text(
        'Layanan warga',
        style: Theme.of(context).textTheme.headlineSmall
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
      const Text('Pilih layanan untuk mengisi permohonan.'),
      const SizedBox(height: 8),
      ...bidangLayanan.map(
        (name) => Card(
          child: ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.account_balance_outlined),
            ),
            title: Text(name),
            subtitle: const Text('Informasi dan pengajuan layanan'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.detailForm,
              arguments: name,
            ),
          ),
        ),
      ),
    ],
  );
}

class FormulirPage extends StatefulWidget {
  const FormulirPage({super.key, required this.bidang});
  final String bidang;
  @override
  State<FormulirPage> createState() => _FormulirPageState();
}

class _FormulirPageState extends State<FormulirPage> {
  final nama = TextEditingController(), email = TextEditingController();
  bool consent = false, loading = false;
  String sesi = 'Pagi';
  @override
  void dispose() {
    nama.dispose();
    email.dispose();
    super.dispose();
  }

  bool get valid =>
      nama.text.trim().isNotEmpty && email.text.contains('@') && consent;
  Future<void> submit() async {
    setState(() => loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    context.read<PengajuanModel>().tambah(
      Pengajuan(
        nama: nama.text.trim(),
        email: email.text.trim(),
        bidang: widget.bidang,
        sesi: sesi,
      ),
    );
    setState(() => loading = false);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pengajuan berhasil disimpan.')),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Formulir ${widget.bidang}')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextField(
          controller: nama,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            labelText: 'Nama lengkap',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: email,
          onChanged: (_) => setState(() {}),
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            border: OutlineInputBorder(),
          ),
        ),
        if (email.text.isNotEmpty && !email.text.contains('@'))
          const Padding(
            padding: EdgeInsets.only(top: 5),
            child: Text(
              'Email harus mengandung @',
              style: TextStyle(color: Colors.red),
            ),
          ),
        CheckboxListTile(
          value: consent,
          onChanged: (v) => setState(() => consent = v ?? false),
          contentPadding: EdgeInsets.zero,
          title: const Text('Saya menyetujui penggunaan data pribadi'),
        ),
        const Text(
          'Sesi kunjungan',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        RadioGroup<String>(
          groupValue: sesi,
          onChanged: (value) {
            if (value != null) setState(() => sesi = value);
          },
          child: Column(
            children: ['Pagi', 'Siang', 'Sore']
                .map(
                  (value) => RadioListTile<String>(
                    title: Text(value),
                    value: value,
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: !valid || loading ? null : submit,
          icon: loading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.send_outlined),
          label: Text(loading ? 'Mengirim...' : 'Kirim Pengajuan'),
        ),
      ],
    ),
  );
}

class WargaPage extends StatelessWidget {
  const WargaPage({super.key});
  @override
  Widget build(BuildContext context) {
    final model = context.watch<PengajuanModel>();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Riwayat pengajuan',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Text('Total pengajuan: ${model.total}'),
        if (model.items.isEmpty)
          const Card(child: ListTile(title: Text('Belum ada pengajuan'))),
        ...model.items.map(
          (item) => GestureDetector(
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.detailPengajuan,
              arguments: item,
            ),
            onLongPress: () {
              context.read<PengajuanModel>().tandaiSelesai(item);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pengajuan ditandai selesai.')),
              );
            },
            child: Card(
              child: ListTile(
                leading: Icon(
                  item.selesai
                      ? Icons.check_circle_outline
                      : Icons.assignment_outlined,
                ),
                title: Text(item.bidang),
                subtitle: Text('${item.nama} • sesi ${item.sesi}'),
                trailing: Text(item.selesai ? 'Selesai' : 'Diproses'),
              ),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text(
            'Sentuh kartu untuk detail; tekan lama untuk menandai selesai.',
          ),
        ),
      ],
    );
  }
}

class DetailPengajuanPage extends StatelessWidget {
  const DetailPengajuanPage({super.key, required this.item});
  final Pengajuan item;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Rincian Pengajuan')),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.nama, style: Theme.of(context).textTheme.headlineSmall),
          Text(item.email),
          const SizedBox(height: 16),
          Text('Bidang: ${item.bidang}'),
          Text('Sesi: ${item.sesi}'),
          Text('Status: ${item.selesai ? 'Selesai' : 'Diproses'}'),
        ],
      ),
    ),
  );
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final input = TextEditingController();
  final messages = <Map<String, String>>[
    {'sender': 'petugas', 'text': 'Selamat datang. Ada yang bisa dibantu?'},
    {'sender': 'warga', 'text': 'Saya ingin bertanya jadwal layanan.'},
  ];
  void send() {
    final value = input.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add({'sender': 'warga', 'text': value});
      input.clear();
    });
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: ListView.builder(
          reverse: true,
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (context, reverseIndex) {
            final item = messages[messages.length - 1 - reverseIndex];
            final mine = item['sender'] == 'warga';
            return Align(
              alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                constraints: const BoxConstraints(maxWidth: 280),
                decoration: BoxDecoration(
                  color: mine
                      ? Theme.of(context).colorScheme.primaryContainer
                      : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(item['text']!),
              ),
            );
          },
        ),
      ),
      SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: input,
                  decoration: const InputDecoration(
                    hintText: 'Tulis pesan',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(onPressed: send, icon: const Icon(Icons.send)),
            ],
          ),
        ),
      ),
    ],
  );
}

class PetaPage extends StatelessWidget {
  const PetaPage({super.key});
  static const locations = [
    LatLng(-6.9147, 107.6098),
    LatLng(-6.9012, 107.6184),
    LatLng(-6.9275, 107.6041),
  ];
  @override
  Widget build(BuildContext context) => googleMapsEnabled
      ? GoogleMap(
          initialCameraPosition: const CameraPosition(
            target: LatLng(-6.9147, 107.6098),
            zoom: 12,
          ),
          markers: {
            for (var i = 0; i < locations.length; i++)
              Marker(
                markerId: MarkerId('kantor-$i'),
                position: locations[i],
                infoWindow: InfoWindow(
                  title: 'Kantor layanan ${i + 1}',
                ),
              ),
          },
        )
      : const _PratinjauPeta();
}

class _PratinjauPeta extends StatelessWidget {
  const _PratinjauPeta();
  @override
  Widget build(BuildContext context) => Column(
    children: [
      const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Lokasi Kantor Layanan',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      Expanded(
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _PetaPainter())),
            const Positioned(left: 40, top: 60, child: _Pin('Kantor 1')),
            const Positioned(right: 48, top: 145, child: _Pin('Kantor 2')),
            const Positioned(left: 120, bottom: 90, child: _Pin('Kantor 3')),
          ],
        ),
      ),
      const Padding(
        padding: EdgeInsets.all(12),
        child: Text(
          'Pratinjau lokal; tambahkan kunci API untuk menampilkan Google Maps.',
        ),
      ),
    ],
  );
}

class _Pin extends StatelessWidget {
  const _Pin(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      const Icon(Icons.location_on, color: Color(0xff27664d), size: 36),
      Container(
        padding: const EdgeInsets.all(5),
        color: Colors.white,
        child: Text(label),
      ),
    ],
  );
}

class _PetaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()..color = const Color(0xffe8ece6);
    canvas.drawRect(Offset.zero & size, background);
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 13
      ..style = PaintingStyle.stroke;
    final path1 = Path()
      ..moveTo(0, size.height * .25)
      ..lineTo(size.width, size.height * .7);
    final path2 = Path()
      ..moveTo(size.width * .4, 0)
      ..lineTo(size.width * .6, size.height);
    canvas.drawPath(path1, road);
    canvas.drawPath(path2, road);
    final fine = Paint()
      ..color = const Color(0xffd7ded3)
      ..strokeWidth = 2;
    for (var i = 1; i < 6; i++) {
      canvas.drawLine(
        Offset(0, size.height * i / 7),
        Offset(size.width, size.height * i / 7),
        fine,
      );
      canvas.drawLine(
        Offset(size.width * i / 7, 0),
        Offset(size.width * i / 7, size.height),
        fine,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class StatistikPage extends StatelessWidget {
  const StatistikPage({super.key});
  @override
  Widget build(BuildContext context) {
    final counts = context.watch<PengajuanModel>().hitungPerBidang;
    final labels = counts.keys.toList();
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          'Statistik Layanan',
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 25),
        SizedBox(
          height: 280,
          child: BarChart(
            BarChartData(
              maxY: (counts.values.fold<int>(0, (a, b) => a > b ? a : b) + 2)
                  .toDouble(),
              barGroups: List.generate(
                labels.length,
                (i) => BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: counts[labels[i]]!.toDouble(),
                      width: 28,
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final i = value.toInt();
                      return i < labels.length
                          ? Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                labels[i],
                                style: const TextStyle(fontSize: 10),
                              ),
                            )
                          : const SizedBox.shrink();
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        ...labels.map(
          (name) => ListTile(
            title: Text(name),
            trailing: Text(counts[name].toString()),
          ),
        ),
      ],
    );
  }
}

class HalamanTidakDikenal extends StatelessWidget {
  const HalamanTidakDikenal({super.key, required this.route});
  final String route;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Route tidak ditemukan')),
    body: Center(child: Text('Route $route tidak terdaftar.')),
  );
}
