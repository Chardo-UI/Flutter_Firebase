import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import './tampildata.dart';

class TambahData extends StatelessWidget {
  const TambahData({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tambah Data',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const TambahDataPage(title: 'Tambah Data'),
    );
  }
}

class TambahDataPage extends StatefulWidget {
  const TambahDataPage({super.key, required this.title});
  final String title;
  @override
  State<TambahDataPage> createState() => _TambahDataPageState();
}

class _TambahDataPageState extends State<TambahDataPage> {
  TextEditingController namaController = TextEditingController();
  TextEditingController umurController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Tambah Data'),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16.0),
            child: TextField(
              controller: namaController,
              decoration: InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(16.0),
            child: TextField(
              controller: umurController,
              decoration: InputDecoration(
                labelText: 'Umur',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(16.0),
            child: TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
            ),
            onPressed: () {
              String nama = namaController.text;
              String umur = umurController.text;
              String email = emailController.text;
              CollectionReference colref = FirebaseFirestore.instance.collection("users");
              colref.add({
                "name": nama,
                "age": int.parse(umur),
                "email": email
              });
              namaController.clear();
              umurController.clear();
              emailController.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Data berhasil disimpan'),
                ),
              );
              Future.delayed(Duration(seconds: 2));
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TampilData()));
            },
            child: Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
