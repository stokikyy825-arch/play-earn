
import 'package:flutter/material.dart';

void main() {
  runApp(const PlayEarnApp());
}

class PlayEarnApp extends StatelessWidget {
  const PlayEarnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PLAY & EARN',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF100D18),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5CF6),
          brightness: Brightness.dark,
        ),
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
          'PLAY & EARN',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1B1427),
        actions: const [
          Icon(Icons.notifications_none),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat Datang!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Mainkan game dan kumpulkan poin virtual.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF8B5CF6),
                    Color(0xFF4C1D95),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TOTAL POIN'),
                  SizedBox(height: 10),
                  Text(
                    '0 Poin',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('Ayo kumpulkan poin dari permainan!'),
                ],
              ),
            ),

            const SizedBox(height: 28),
            const Text(
              'Mini Games',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            gameCard(
              context,
              'Tebak Angka',
              'Tebak angka yang benar.',
              Icons.numbers,
            ),
            gameCard(
              context,
              'Kuis Pintar',
              'Jawab pertanyaan dan kumpulkan skor.',
              Icons.quiz,
            ),
            gameCard(
              context,
              'Memory Match',
              'Cocokkan pasangan kartu.',
              Icons.grid_view,
            ),
            gameCard(
              context,
              'Puzzle',
              'Susun potongan gambar.',
              Icons.extension,
            ),
            gameCard(
              context,
              'Tap Challenge',
              'Uji kecepatan dan ketepatan.',
              Icons.touch_app,
            ),

            const SizedBox(height: 25),
            const Text(
              'Hadiah Aplikasi',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF1B1427),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.card_giftcard,
                    color: Color(0xFFA78BFA),
                    size: 35,
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      'Katalog hadiah dan penukaran poin akan tersedia setelah sistem hadiah diaktifkan.',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget gameCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
  ) {
    return Card(
      color: const Color(0xFF1B1427),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFFA78BFA),
          size: 30,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title akan segera tersedia!')),
          );
        },
      ),
    );
  }
}
