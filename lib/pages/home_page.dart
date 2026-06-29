import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'tambah_aduan_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List data = [];

  Future<void> getData() async {
    var response = await http.get(
      Uri.parse("http://10.171.243.49/aduan_jalan_project/api/get_aduan.php"),
    );
    if (mounted) setState(() => data = jsonDecode(response.body));
  }

  Future<void> deleteData(String id) async {
    var response = await http.post(
      Uri.parse("http://10.171.243.49/aduan_jalan_project/api/hapus_aduan.php"),
      body: {"id": id},
    );
    if (jsonDecode(response.body)['success'] == true) {
      getData();
    }
  }

  // Fungsi untuk memunculkan pop up konfirmasi
  void confirmDelete(String id, String lokasi) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Konfirmasi Hapus"),
          content: Text("Yakin ingin menghapus aduan di $lokasi?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                deleteData(id);
                Navigator.pop(context);
              },
              child: const Text("Hapus", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Background lebih soft
      appBar: AppBar(
        title: const Text(
          "Aduan Jalan Rusak",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed:
                () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false,
                ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () async {
          if (await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TambahAduanPage()),
              ) ==
              true)
            getData();
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body:
          data.isEmpty
              ? const Center(child: Text("Belum ada aduan"))
              : ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: data.length,
                itemBuilder:
                    (context, index) => Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        leading: const CircleAvatar(
                          backgroundColor: Colors.orangeAccent,
                          child: Icon(
                            Icons.warning_amber_rounded,
                            color: Colors.white,
                          ),
                        ),
                        title: Text(
                          data[index]['lokasi'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(data[index]['deskripsi']),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete_forever,
                            color: Colors.redAccent,
                          ),
                          onPressed:
                              () => confirmDelete(
                                data[index]['id'].toString(),
                                data[index]['lokasi'],
                              ),
                        ),
                      ),
                    ),
              ),
    );
  }
}
