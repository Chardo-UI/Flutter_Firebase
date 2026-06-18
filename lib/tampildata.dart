import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_x/firebase_options.dart';
import './tambahdata.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TampilData(),
    ),
  );
}



class TampilData extends StatefulWidget {
  @override
  State<TampilData> createState() => _TampilDataState();
}

class _TampilDataState extends State<TampilData> {
  var colref = FirebaseFirestore.instance.collection("users");

  late List<Map<String, dynamic>> listdata = [];

  tampilData() async {
    final data = await colref.get();
    data.docs.forEach((element) {
      listdata.add(element.data());
    });
    setState(() {
      listdata;
    });
  }

  @override
  void initState() {
    super.initState();
    tampilData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tampil Data'),
      ),
      body: ListView.builder
      (
        itemCount: listdata.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(listdata[index]['name']),
              subtitle: Text(listdata[index]['email']),
            ),
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => TambahData()));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}