import 'package:flutter/material.dart';
import 'detail_page.dart';

class RegisterPage extends StatelessWidget {
  final String poli;
  RegisterPage({super.key, required this.poli});

  final TextEditingController namaController = TextEditingController();
  final TextEditingController umurController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pendaftaran'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Poli Tujuan: $poli'),
            const SizedBox(height: 15),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Pasien',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: umurController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Umur',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      nama: namaController.text,
                      umur: umurController.text,
                      poli: poli,
                    ),
                  ),
                );
              },
              child: const Text('Daftar'),
            ),
          ],
        ),
      ),
    );
  }
}