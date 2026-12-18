import 'package:flutter/foundation.dart';

class Pengajuan {
  Pengajuan({
    required this.nama,
    required this.email,
    required this.bidang,
    required this.sesi,
    this.selesai = false,
  });
  final String nama, email, bidang, sesi;
  bool selesai;
}

class PengajuanModel extends ChangeNotifier {
  final List<Pengajuan> _items = [];
  List<Pengajuan> get items => List.unmodifiable(_items);
  int get total => _items.length;
  Map<String, int> get hitungPerBidang {
    final values = {'Administrasi': 0, 'Kesehatan': 0, 'Transportasi': 0};
    for (final item in _items) {
      final key = values.containsKey(item.bidang)
          ? item.bidang
          : 'Administrasi';
      values[key] = values[key]! + 1;
    }
    return values;
  }

  void tambah(Pengajuan item) {
    _items.insert(0, item);
    notifyListeners();
  }

  void tandaiSelesai(Pengajuan item) {
    item.selesai = true;
    notifyListeners();
  }
}
