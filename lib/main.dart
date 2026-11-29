import 'package:flutter/material.dart';

void main() {
  runApp(const MGBuzzer());
}

class MGBuzzer extends StatelessWidget {
  const MGBuzzer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MG BUZZER',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.amber,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MG BUZZER',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.campaign,
              size: 90,
              color: Colors.amber,
            ),
            const SizedBox(height: 20),
            const Text(
              'SELAMAT DATANG',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              ),
            ),
            const SizedBox(height: 10),
            const Text('Platform Tugas MG BUZZER'),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              child: const Text('MULAI'),
            ),
          ],
        ),
      ),
    );
  }
}