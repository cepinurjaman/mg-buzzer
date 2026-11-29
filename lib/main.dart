import 'package:flutter/material.dart';

void main() => runApp(const MGBuzzer());

class MGBuzzer extends StatelessWidget {
  const MGBuzzer({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MG BUZZER',
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF151219),
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.amber,
            brightness: Brightness.dark,
          ),
        ),
        home: const WelcomePage(),
      );
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text(
            'MG BUZZER',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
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
                const Text(
                  'Platform Tugas MG BUZZER',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: 170,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const DashboardPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'MULAI',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final pages = const [
    DashboardHome(),
    SectionPage(
      title: 'TUGAS',
      icon: Icons.assignment_outlined,
      description: 'Daftar tugas akan ditampilkan di sini.',
    ),
    SectionPage(
      title: 'PEKERJAAN',
      icon: Icons.work_outline,
      description: 'Daftar pekerjaan akan ditampilkan di sini.',
    ),
    SectionPage(
      title: 'PROFIL',
      icon: Icons.person_outline,
      description: 'Informasi profil pengguna akan ditampilkan di sini.',
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text(
            'MG BUZZER',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: pages[selectedIndex],
        bottomNavigationBar: NavigationBar(
          backgroundColor: const Color(0xFF211D25),
          indicatorColor: Colors.amber.withOpacity(0.2),
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.assignment_outlined),
              label: 'Tugas',
            ),
            NavigationDestination(
              icon: Icon(Icons.work_outline),
              label: 'Pekerjaan',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'Profil',
            ),
          ],
        ),
      );
}

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'SELAMAT DATANG DI MG BUZZER',
            style: TextStyle(
              color: Colors.amber,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Pilih menu untuk melanjutkan.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 24),

          _MenuCard(
            icon: Icons.assignment_outlined,
            title: 'Tugas',
            subtitle: 'Lihat daftar tugas',
            onTap: () => _open(
              context,
              'TUGAS',
              Icons.assignment_outlined,
              'Daftar tugas akan ditampilkan di sini.',
            ),
          ),

          _MenuCard(
            icon: Icons.work_outline,
            title: 'Pekerjaan',
            subtitle: 'Lihat daftar pekerjaan',
            onTap: () => _open(
              context,
              'PEKERJAAN',
              Icons.work_outline,
              'Daftar pekerjaan akan ditampilkan di sini.',
            ),
          ),

          _MenuCard(
            icon: Icons.person_outline,
            title: 'Profil',
            subtitle: 'Lihat informasi pengguna',
            onTap: () => _open(
              context,
              'PROFIL',
              Icons.person_outline,
              'Informasi profil pengguna akan ditampilkan di sini.',
            ),
          ),
        ],
      );

  void _open(
    BuildContext context,
    String title,
    IconData icon,
    String description,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SectionPage(
          title: title,
          icon: icon,
          description: description,
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        color: const Color(0xFF24202A),
        margin: const EdgeInsets.only(bottom: 14),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Icon(
            icon,
            color: Colors.amber,
            size: 32,
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(subtitle),
          trailing: const Icon(
            Icons.chevron_right,
            color: Colors.amber,
          ),
          onTap: onTap,
        ),
      );
}

class SectionPage extends StatelessWidget {
  const SectionPage({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
  });

  final String title;
  final IconData icon;
  final String description;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 72,
                  color: Colors.amber,
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}