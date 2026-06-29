import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TambahAduanPage extends StatefulWidget {
  const TambahAduanPage({super.key});

  @override
  State<TambahAduanPage> createState() => _TambahAduanPageState();
}

class _TambahAduanPageState extends State<TambahAduanPage> {
  final lokasiC = TextEditingController();
  final deskripsiC = TextEditingController();

  Future simpanAduan() async {
    var response = await http.post(
      Uri.parse(
        "http://10.171.243.49/api/aduan_jalan_project/api/tambah_aduan.php",
      ),
      body: {"lokasi": lokasiC.text, "deskripsi": deskripsiC.text},
    );
    var data = jsonDecode(response.body);
    if (data['success'] == true) {
      if (mounted) Navigator.pop(context, true);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Gagal menyimpan aduan")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lapor Jalan Rusak"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: lokasiC,
              decoration: const InputDecoration(
                labelText: "Lokasi Jalan (Contoh: Jl. Sudirman)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: deskripsiC,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Deskripsi Kerusakan",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: simpanAduan,
                child: const Text(
                  "KIRIM ADUAN",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
