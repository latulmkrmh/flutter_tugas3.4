import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String nama;
  final String umur;
  final String poli;

  const DetailPage({
    super.key,
    required this.nama,
    required this.umur,
    required this.poli,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pendaftaran'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.pink.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nama Pasien : $nama'),
              Text('Umur        : $umur'),
              Text('Poli        : $poli'),
              const SizedBox(height: 20),
              const Text(
                'Pendaftaran berhasil dilakukan.',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.pink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}