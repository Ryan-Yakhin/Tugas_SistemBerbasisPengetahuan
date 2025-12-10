import 'package:flutter/material.dart';
import 'package:sistem_pakar_rekomendasi_menu_masakan_dengan_forward_chaining_menggunakan_flutter/halaman_utama.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          // Menggunakan PageRouteBuilder untuk animasi custom
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const HalamanUtama(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              // Efek Fade (Muncul perlahan)
              const begin = 0.0;
              const end = 1.0;
              const curve = Curves.easeIn;

              var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

              return FadeTransition(
                opacity: animation.drive(tween),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 800), // Durasi transisi
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Image.asset(
          'assets/masak1.png',
        ),
      ),
    );
  }
}
