import 'package:flutter/material.dart';
import 'regscreen.dart';
import 'forgotscreen.dart';

class LogScreen extends StatelessWidget {
  const LogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Авторизація")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://placehold.co/150x150/fdd835/000000?text=Logo',
              height: 150,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.lock, size: 150),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: loginController,
              decoration: const InputDecoration(labelText: "Логін"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Пароль"),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => const AlertDialog(
                    title: Text("Сповіщення"),
                    content: Text("Відсутня функція"),
                  ),
                );
              },
              child: const Text("Увійти"),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegScreen()),
                );
              },
              child: const Text("Створити акаунт"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ForgotScreen()),
                );
              },
              child: const Text("Забули пароль?"),
            ),
          ],
        ),
      ),
    );
  }
}