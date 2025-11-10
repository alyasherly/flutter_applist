import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Mahasiswa',
      home: const MahasiswaPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Mahasiswa {
  final String nama;
  final String nim;
  final String jurusan;
  final String avatar;

  const Mahasiswa({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.avatar,
  });
}

class MahasiswaPage extends StatelessWidget {
  const MahasiswaPage({super.key});

  final List<Mahasiswa> dataMahasiswa = const [
    Mahasiswa(nama: "Alya Sherly", nim: "22670107", jurusan: "Informatika", avatar: "A"),
    Mahasiswa(nama: "Budiman Zahri", nim: "21xxxxxx", jurusan: "Teknik Mekatronika", avatar: "B"),
    Mahasiswa(nama: "Citra Kusuma", nim: "23xxxxxx", jurusan: "Teknik Komputer", avatar: "C"),
    Mahasiswa(nama: "Dimas Saputra", nim: "23xxxxxx", jurusan: "Informatika", avatar: "D"),
    Mahasiswa(nama: "Eka Ramadhani", nim: "23xxxxxx", jurusan: "Sistem Informasi", avatar: "E"),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      Colors.blue.shade50,
      Colors.green.shade50,
      Colors.pink.shade50,
      Colors.orange.shade50,
      Colors.purple.shade50,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(6),
        itemCount: dataMahasiswa.length,
        itemBuilder: (context, index) {
          final mhs = dataMahasiswa[index];
          final bgColor = colors[index % colors.length];

          return Container(
            margin: const EdgeInsets.only(bottom: 6),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade700
                )
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(8),
              leading: CircleAvatar(
                radius: 12,
                backgroundColor: Colors.blue.shade300,
                child: Text(
                  mhs.avatar,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                mhs.nama,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("NIM: ${mhs.nim}"),
                    Text("Jurusan: ${mhs.jurusan}"),
                  ],
                ),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: Colors.grey.shade700,
              ),
            ),
          );
        },
      ),
    );
  }
}
