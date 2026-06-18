import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: ElevatedButton(onPressed: () {
            CollectionReference colref = FirebaseFirestore.instance.collection("users");
            colref.add({
              "name": "Kevin",
              "age": 28,
              "email": "kevin@example.com"
            });
          }, child: Text("SIMPAN")
          ),
        ),
      ),
    );
  }
}
