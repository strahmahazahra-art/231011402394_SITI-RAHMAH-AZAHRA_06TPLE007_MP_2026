import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: WorkshopPage());
  }
}

class WorkshopPage extends StatelessWidget {
  Widget workshopCard(
    String judul,
    String tanggal,
    String lokasi,
    String kuota,
  ) {
    return Card(
      elevation: 5,
      margin: EdgeInsets.all(10),

      child: Padding(
        padding: EdgeInsets.all(15),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              judul,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text('Tanggal : $tanggal'),
            Text('Lokasi : $lokasi'),
            Text('Kuota : $kuota'),

            SizedBox(height: 15),

            Align(
              alignment: Alignment.centerRight,

              child: ElevatedButton(
                onPressed: () {
                  print('Daftar berhasil');
                },

                child: Text('Daftar'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Workshop Kampus'),
        backgroundColor: Colors.blue,
      ),

      body: ListView(
        children: [
          workshopCard(
            'Flutter UI Design',
            '10 Mei 2026',
            'Aula Kampus',
            '30 Peserta',
          ),

          workshopCard(
            'Mobile App Development',
            '15 Mei 2026',
            'Lab Komputer',
            '25 Peserta',
          ),

          workshopCard(
            'UI/UX Mobile Design',
            '20 Mei 2026',
            'Ruang Seminar',
            '40 Peserta',
          ),
        ],
      ),
    );
  }
}
