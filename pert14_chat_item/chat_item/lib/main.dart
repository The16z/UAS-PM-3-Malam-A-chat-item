import 'package:flutter/material.dart';
import 'chat_item.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyPage(),
  ));
}

class MyPage extends StatelessWidget {
  // Tetap gunakan const di constructor agar aplikasi ringan
  const MyPage({super.key});

  // Gunakan static const agar List ini tidak dibuat ulang setiap build
  // Ini akan menghilangkan garis kuning tanpa merusak constructor const di atas
  static const List<Map<String, String>> dataChat = [
    {
      "nama": "Darren Monvago",
      "bulan": "Januari",
      "gambar": "images/avatar.jpg",
      "pesan": "Selamat Pagi Bu Maya dan Pak Bayu"
    },
    {
      "nama": "Bu Maya",
      "bulan": "Februari",
      "gambar": "images/cewe.jpg",
      "pesan": "Silakan dikerjakan UAS PKB adik-adik"
    },
    {
      "nama": "Pak Bayu",
      "bulan": "Maret",
      "gambar": "images/cowo.jpg",
      "pesan": "Selamat mengerjakan UAS PM"
    },
    {
      "nama": "Murid-murid",
      "bulan": "April",
      "gambar": "images/murid.jpg",
      "pesan": "Terimakasih Banyak Ibu Maya, Pak Bayu dan Pak Jijon"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Aplikasi Chat"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: dataChat.length,
        itemBuilder: (context, index) {
          final item = dataChat[index];
          return ChatItem(
            nama: item["nama"]!,
            bulan: item["bulan"]!,
            gambar: item["gambar"]!,
            pesan: item["pesan"]!,
          );
        },
      ),
    );
  }
}