import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(const VirusGame());
}

class VirusGame extends StatelessWidget {
  const VirusGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Virus Game',
      home: const SplashScreen(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.coronavirus,
              size: 100,
            ),
            const SizedBox(height: 20),
            const Text(
              'Virus Game',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 50),

            // Google
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Login Google
                },
                icon: const Icon(Icons.login),
                label: const Text("Continuar con Google"),
              ),
            ),

            const SizedBox(height: 15),

            // Apple
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Login Apple
                },
                icon: const Icon(Icons.apple),
                label: const Text("Continuar con Apple"),
              ),
            ),

            const SizedBox(height: 15),

            // Invitado
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () {
                  // Entrar como invitado
                },
                child: const Text("Entrar como invitado"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
