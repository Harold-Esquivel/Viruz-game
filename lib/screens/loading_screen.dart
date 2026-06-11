import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'package:flutter/services.dart'; // <-- Agrega esto

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  double progress = 0;

  @override
  void initState() {
    super.initState();
    // Oculta la barra superior e inferior para pantalla completa
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    loadGame();
  }

  Future<void> loadGame() async {
    for (int i = 0; i <= 100; i++) {
      await Future.delayed(
        const Duration(milliseconds: 30),
      );

      if (!mounted) return;

      setState(() {
        progress = i / 100;
      });
    }

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/background.png",
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          Stack(
            children: [
              Positioned(
                top: 250.0,
                left: 10.0,
                child: Image.asset(
                  "assets/images/marca.png",
                  width: 90,
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 100,
                  right: 100,
                  bottom: 40,
                ),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
