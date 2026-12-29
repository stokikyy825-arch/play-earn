import 'package:flutter/material.dart';

void main() => runApp(const PlayEarnApp());

const purple = Color(0xFF8B5CF6);
const deepPurple = Color(0xFF6D28D9);
const background = Color(0xFF100D18);
const surface = Color(0xFF1B1627);

class PlayEarnApp extends StatelessWidget {
  const PlayEarnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PLAY & EARN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
          surface: surface,
        ),
        fontFamily: 'Roboto',
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isRegister = false;
  bool obscure = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void enterDemo() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 28),
                  Container(
                    height: 88,
                    width: 88,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [purple, deepPurple],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color: purple.withOpacity(.28),
                          blurRadius: 28,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: const Icon(Icons.sports_esports_rounded,
                        size: 46, color: Colors.white),
                  ),
                  const Text(
                    'PLAY & EARN',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 29,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Mainkan game. Kumpulkan poin. Nikmati hadiah.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white.withOpacity(.62)),
                  ),
                  const SizedBox(height: 36),
                  Text(
                    isRegister ? 'Buat akun baru' : 'Selamat datang kembali',
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: passwordController,
                    obscureText: obscure,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => obscure = !obscure),
                        icon: Icon(obscure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: enterDemo,
                    style: FilledButton.styleFrom(
                      backgroundColor: purple,
                      minimumSize: const Size.fromHeight(54),
                    ),
                    child: Text(isRegister ? 'DAFTAR (DEMO)' : 'MASUK (DEMO)'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: enterDemo,
                    icon: const Icon(Icons.g_mobiledata, size: 30),
                    label: const Text('Lanjutkan dengan Google (demo)'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      side: BorderSide(color: purple.withOpacity(.55)),
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() => isRegister = !isRegister),
                    child: Text(isRegister
                        ? 'Sudah punya akun? Masuk'
                        : 'Belum punya akun? Daftar'),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Mode prototipe: autentikasi belum aktif. Jangan gunakan kata sandi asli.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 11, color: Colors.white.withOpacity(.42)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;
  int points = 1250;

  void addDemoPoints(int amount) {
    setState(() => points += amount);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Simulasi: +$amount poin virtual')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(points: points, onPlay: () => setState(() => selectedIndex = 1)),
      GamesPage(onEarn: addDemoPoints),
      const RewardsPage(),
      WalletPage(points: points),
      const ProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => selectedIndex = index),
        backgroundColor: const Color(0xFF171220),
        indicatorColor: purple.withOpacity(.22),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.videogame_asset_outlined),
              selectedIcon: Icon(Icons.videogame_asset),
              label: 'Games'),
          NavigationDestination(
              icon: Icon(Icons.card_giftcard_outlined),
              selectedIcon: Icon(Icons.card_giftcard),
              label: 'Rewards'),
          NavigationDestination(
              icon: Icon(Icons.account_balance_wallet_outlined),
              selectedIcon: Icon(Icons.account_balance_wallet),
              label: 'Wallet'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final int points;
  final VoidCallback onPlay;
  const HomePage({super.key, required this.points, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('PLAY & EARN',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                  SizedBox(height: 4),
                  Text('Siap bermain hari ini?',
                      style: TextStyle(color: Colors.white60)),
                ],
              ),
            ),
            CircleAvatar(
              backgroundColor: purple.withOpacity(.2),
              child: const Icon(Icons.notifications_none, color: purple),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7138C8), Color(0xFF35205C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('TOTAL POIN VIRTUAL',
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      letterSpacing: 1.1)),
              const SizedBox(height: 8),
              Text('$points',
                  style: const TextStyle(
                      fontSize: 38, fontWeight: FontWeight.w900)),
              const Text('POIN', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.tonal(
                  onPressed: onPlay,
                  child: const Text('Mulai bermain'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        const SectionTitle(title: 'Aktivitas hari ini', action: 'Lihat semua'),
        const SizedBox(height: 12),
        Row(
          children: const [
            Expanded(
              child: StatCard(
                  icon: Icons.sports_esports,
                  label: 'Game dimainkan',
                  value: '0'),
            ),
            SizedBox(width: 12),
            Expanded(
              child: StatCard(
                  icon: Icons.stars_rounded,
                  label: 'Poin diperoleh',
                  value: '0'),
            ),
          ],
        ),
        const SizedBox(height: 26),
        const SectionTitle(title: 'Game pilihan', action: 'Lihat semua'),
        const SizedBox(height: 12),
        const GameTile(
            icon: Icons.tag,
            title: 'Tebak Angka',
            subtitle: 'Tebak angka rahasia'),
        const GameTile(
            icon: Icons.extension,
            title: 'Puzzle',
            subtitle: 'Susun potongan gambar'),
        const SizedBox(height: 18),
        Text(
          'Poin pada prototipe ini hanya simulasi dan belum memiliki nilai uang.',
          style: TextStyle(
              color: Colors.white.withOpacity(.42), fontSize: 11),
        ),
      ],
    );
  }
}

class GamesPage extends StatelessWidget {
  final void Function(int) onEarn;
  const GamesPage({super.key, required this.onEarn});

  @override
  Widget build(BuildContext context) {
    final games = [
      (Icons.tag, 'Tebak Angka', 'Tebak angka rahasia', 10),
      (Icons.extension, 'Puzzle', 'Susun gambar hingga lengkap', 15),
      (Icons.style, 'Memory Match', 'Cari pasangan kartu', 10),
      (Icons.quiz, 'Kuis Pintar', 'Jawab pertanyaan umum', 10),
      (Icons.touch_app, 'Quick Tap', 'Uji kecepatan reaksimu', 5),
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Mini Games',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Pilih permainan favoritmu.',
            style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 20),
        for (final game in games)
          Card(
            color: surface,
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: purple.withOpacity(.18),
                child: Icon(game.$1, color: purple),
              ),
              title: Text(game.$2,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(game.$3),
              trailing: FilledButton(
                onPressed: () => onEarn(game.$4),
                child: const Text('Main'),
              ),
            ),
          ),
        const SizedBox(height: 12),
        Text(
          'Tombol Main saat ini hanya menguji penambahan poin. Mekanisme permainan dan validasi skor dibuat pada tahap berikutnya.',
          style: TextStyle(color: Colors.white.withOpacity(.45), fontSize: 11),
        ),
      ],
    );
  }
}

class RewardsPage extends StatelessWidget {
  const RewardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Rewards',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Katalog hadiah virtual dalam aplikasi.',
            style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 20),
        const RewardTile(
            icon: Icons.palette_outlined,
            title: 'Tema Ungu Eksklusif',
            cost: '500 poin',
            description: 'Tema tampilan profil'),
        const RewardTile(
            icon: Icons.workspace_premium_outlined,
            title: 'Lencana Pro Player',
            cost: '1.000 poin',
            description: 'Lencana untuk profil pemain'),
        const RewardTile(
            icon: Icons.emoji_events_outlined,
            title: 'Avatar Spesial',
            cost: '1.500 poin',
            description: 'Koleksi avatar digital'),
        const SizedBox(height: 12),
        Text(
          'Hadiah pada tahap prototipe belum dapat diklaim atau ditukar menjadi uang.',
          style: TextStyle(color: Colors.white.withOpacity(.45), fontSize: 11),
        ),
      ],
    );
  }
}

class WalletPage extends StatelessWidget {
  final int points;
  const WalletPage({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Wallet',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: purple.withOpacity(.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Poin virtual tersedia',
                  style: TextStyle(color: Colors.white60)),
              const SizedBox(height: 10),
              Text('$points POIN',
                  style: const TextStyle(
                      fontSize: 32, fontWeight: FontWeight.w900)),
              const SizedBox(height: 16),
              const Text('Riwayat transaksi akan tersedia setelah database diaktifkan.',
                  style: TextStyle(color: Colors.white54, fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Profil',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
        const SizedBox(height: 22),
        const CircleAvatar(
          radius: 42,
          backgroundColor: Color(0xFF34224F),
          child: Icon(Icons.person, size: 42, color: purple),
        ),
        const SizedBox(height: 12),
        const Text('Pemain Demo',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const Text('demo@playandearn.app',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54)),
        const SizedBox(height: 24),
        const ProfileOption(icon: Icons.person_outline, title: 'Edit profil'),
        const ProfileOption(
            icon: Icons.notifications_outlined, title: 'Notifikasi'),
        const ProfileOption(
            icon: Icons.privacy_tip_outlined, title: 'Privasi dan keamanan'),
        const ProfileOption(icon: Icons.help_outline, title: 'Pusat bantuan'),
        const ProfileOption(icon: Icons.info_outline, title: 'Tentang aplikasi'),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String action;
  const SectionTitle({super.key, required this.title, required this.action});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: Text(title,
                style:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          ),
          Text(action, style: const TextStyle(color: purple, fontSize: 12)),
        ],
      );
}

class StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const StatCard(
      {super.key,
      required this.icon,
      required this.label,
      required this.value});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: purple),
            const SizedBox(height: 12),
            Text(value,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(label,
                style: const TextStyle(color: Colors.white60, fontSize: 11)),
          ],
        ),
      );
}

class GameTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const GameTile(
      {super.key,
      required this.icon,
      required this.title,
      required this.subtitle});

  @override
  Widget build(BuildContext context) => Card(
        color: surface,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: purple.withOpacity(.18),
            child: Icon(icon, color: purple),
          ),
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        ),
      );
}

class RewardTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String cost;
  final String description;
  const RewardTile(
      {super.key,
      required this.icon,
      required this.title,
      required this.cost,
      required this.description});

  @override
  Widget build(BuildContext context) => Card(
        color: surface,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: purple.withOpacity(.18),
            child: Icon(icon, color: purple),
          ),
          title: Text(title),
          subtitle: Text(description),
          trailing: Text(cost,
              style: const TextStyle(
                  color: purple, fontWeight: FontWeight.bold)),
        ),
      );
}

class ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  const ProfileOption({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) => Card(
        color: surface,
        child: ListTile(
          leading: Icon(icon, color: purple),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
}
