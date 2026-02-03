import 'package:flutter/material.dart';
import 'login_page.dart';

class ChatItem extends StatelessWidget {
  final String bulan;
  final String nama;
  final String gambar;
  final String pesan; // Tambahkan variabel ini

  const ChatItem({
    super.key,
    required this.bulan,
    required this.nama,
    required this.gambar,
    required this.pesan, // Masukkan ke constructor
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LoginPage(nama: nama),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.lightBlue[100],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          border: Border.all(color: Colors.red, width: 2),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(gambar),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nama, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        const Icon(Icons.check, size: 18),
                        const SizedBox(width: 4),
                        // Menampilkan pesan yang berbeda-beda
                        Expanded(
                          child: Text(
                            pesan, 
                            overflow: TextOverflow.ellipsis, // Agar teks rapi jika kepanjangan
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Text(bulan, style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}