import 'package:flutter/material.dart';
import 'package:sistem_pakar_rekomendasi_menu_masakan_dengan_forward_chaining_menggunakan_flutter/warna.dart';
import 'package:sistem_pakar_rekomendasi_menu_masakan_dengan_forward_chaining_menggunakan_flutter/login_screen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
      theme: lightMode,
    );
  }
}
