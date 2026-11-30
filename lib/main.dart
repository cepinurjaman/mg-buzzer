import 'package:flutter/material.dart';

void main() => runApp(const MGBuzzer());

class MGBuzzer extends StatelessWidget {
  const MGBuzzer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MG BUZZER',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF151515),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.dark,
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardHome(),
      const TaskPage(),
      const SectionPage(
        title: 'PEKERJAAN',
        icon: Icons.work_outline,
        description: 'Daftar pekerjaan kamu.',
      ),
      const SectionPage(
        title: 'PROFIL',
        icon: Icons.person_outline,
        description: 'Informasi profil pengguna.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF211D17),
        title: const Text(
          'MG BUZZER',
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Colors.amber,
            ),
          ),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF211D17),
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
}

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.campaign,
            color: Colors.amber,
            size: 85,
          ),
          const SizedBox(height: 20),
          const Text(
            'SELAMAT DATANG DI MG BUZZER',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.amber,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Platform tugas MG BUZZER',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 25),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              // Pindah ke menu tugas
              final state = context.findAncestorStateOfType<
                  _DashboardPageState>();

              state?.setState(() {
                state.selectedIndex = 1;
              });
            },
            child: const Text('LIHAT TUGAS'),
          ),
        ],
      ),
    );
  }
}

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: const [
        Text(
          'DAFTAR TUGAS',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: Colors.amber,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Pilih tugas yang ingin kamu kerjakan.',
          style: TextStyle(color: Colors.white70),
        ),
        SizedBox(height: 22),

        TaskCard(
          icon: Icons.sports_esports,
          title: 'Blast Game',
          description:
              'Mainkan game yang tersedia dan selesaikan misi untuk mendapatkan hadiah.',
          reward