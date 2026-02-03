import 'package:flutter/material.dart';
import 'chat_item.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyPage(),
  ));
}

class MyPage extends StatelessWidget {
  const MyPage({super.key});

final List<Map<String, String>> dataChat = const [
  {
    "nama": "Pak Bayu", 
    "bulan": "Januari", 
    "gambar": "images/avatar.jpg", 
    "pesan": "Selamat mengerjakan UAS PM"
  },
  {
    "nama": "Bu Maya", 
    "bulan": "Februari", 
    "gambar": "images/cewe.jpg", 
    "pesan": "Silakan dikerjakan UAS PKB adik-adik"
  },
  {
    "nama": "Pak Jijon", 
    "bulan": "Maret", 
    "gambar": "images/cowo.jpg", 
    "pesan": "Semoga semua bisa mendapatkan hasil yang terbaik"
  },
  {
    "nama": "Murid", 
    "bulan": "April", 
    "gambar": "images/murid.jpg", 
    "pesan": "Terimakasih Banyak Ibu Maya, Pak Bayu dan Pak Jijon"
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Aplikasi Chat")),
      body: ListView.builder(
        itemCount: dataChat.length,
        itemBuilder: (context, index) {
          // MENGIRIM DATA KE CHAT ITEM
          return ChatItem(
            nama: dataChat[index]["nama"]!,
            bulan: dataChat[index]["bulan"]!,
            gambar: dataChat[index]["gambar"]!,
            pesan: dataChat[index]["pesan"]!,
          );
        },
      ),
    );
  }
}