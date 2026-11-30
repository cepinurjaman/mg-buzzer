import 'package:flutter/material.dart';

void main() {
  runApp(const MGBuzzer());
}

const Color yellow = Color(0xFFFFD600);
const Color black = Color(0xFF111111);
const Color darkGrey = Color(0xFF1E1E1E);

class MGBuzzer extends StatelessWidget {
  const MGBuzzer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MG BUZZER',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: black,
        colorScheme: ColorScheme.fromSeed(
          seedColor: yellow,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

// HALAMAN PEMBUKA
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.campaign, size: 90, color: yellow),
              const SizedBox(height: 20),
              const Text(
                'MG BUZZER',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: yellow,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Platform tugas dan aktivitas digital',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: yellow,
                    foregroundColor: black,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DashboardPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'MULAI',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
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
}

// MODEL TUGAS
class TaskItem {
  final int id;
  final String title;
  final String description;
  final int reward;
  final IconData icon;

  const TaskItem({
    required this.id,
    required this.title,
    required this.description,
    required this.reward,
    required this.icon,
  });
}

// DASHBOARD UTAMA
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final List<TaskItem> tasks = const [
    TaskItem(
      id: 1,
      title: 'Isi Survei Produk',
      description:
          'Isi survei singkat tentang pengalaman menggunakan sebuah produk. Berikan jawaban sesuai pendapat sendiri.',
      reward: 5000,
      icon: Icons.assignment,
    ),
    TaskItem(
      id: 2,
      title: 'Uji Fitur Aplikasi',
      description:
          'Coba fitur aplikasi demo dan tuliskan masukan atau bug yang kamu temukan.',
      reward: 7500,
      icon: Icons.phone_android,
    ),
    TaskItem(
      id: 3,
      title: 'Kuis Pengetahuan',
      description:
          'Baca materi singkat yang disediakan, kemudian jawab pertanyaan kuis.',
      reward: 3000,
      icon: Icons.quiz,
    ),
  ];

  final Set<int> acceptedTasks = {};
  final Set<int> completedTasks = {};

  void takeTask(int id) {
    setState(() {
      acceptedTasks.add(id);
    });
  }

  void completeTask(int id) {
    setState(() {
      completedTasks.add(id);
    });
  }

  int get demoBalance {
    return tasks
        .where((task) => completedTasks.contains(task.id))
        .fold(0, (total, task) => total + task.reward);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardHome(
        onOpenTasks: () => setState(() => selectedIndex = 1),
        onOpenJobs: () => setState(() => selectedIndex = 2),
        onOpenProfile: () => setState(() => selectedIndex = 3),
      ),
      TaskListPage(
        tasks: tasks,
        acceptedTasks: acceptedTasks,
        onTakeTask: takeTask,
      ),
      JobsPage(
        tasks: tasks,
        acceptedTasks: acceptedTasks,
        completedTasks: completedTasks,
        onComplete: completeTask,
      ),
      ProfilePage(
        acceptedCount: acceptedTasks.length,
        completedCount: completedTasks.length,
        balance: demoBalance,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: black,
        title: const Text(
          'MG BUZZER',
          style: TextStyle(
            color: yellow,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none, color: yellow),
          ),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: darkGrey,
        indicatorColor: yellow.withOpacity(0.2),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: yellow),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment, color: yellow),
            label: 'Tugas',
          ),
          NavigationDestination(
            icon: Icon(Icons.work_outline),
            selectedIcon: Icon(Icons.work, color: yellow),
            label: 'Pekerjaan',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: yellow),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// BERANDA
class DashboardHome extends StatelessWidget {
  final VoidCallback onOpenTasks;
  final VoidCallback onOpenJobs;
  final VoidCallback onOpenProfile;

  const DashboardHome({
    super.key,
    required this.onOpenTasks,
    required this.onOpenJobs,
    required this.onOpenProfile,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: yellow,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SELAMAT DATANG!',
                style: TextStyle(
                  color: black,
                  fontWeight: FontWeight.bold,
                  fontSize: 21,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Temukan tugas digital dan kumpulkan poin dari aktivitas yang kamu selesaikan.',
                style: TextStyle(color: black),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'MENU UTAMA',
          style: TextStyle(
            color: yellow,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        MenuCard(
          icon: Icons.assignment,
          title: 'TUGAS TERSEDIA',
          subtitle: 'Lihat dan ambil tugas yang tersedia',
          onTap: onOpenTasks,
        ),
        MenuCard(
          icon: Icons.work,
          title: 'PEKERJAAN SAYA',
          subtitle: 'Pantau tugas yang sudah diambil',
          onTap: onOpenJobs,
        ),
        MenuCard(
          icon: Icons.person,
          title: 'PROFIL SAYA',
          subtitle: 'Lihat informasi akun dan aktivitas',
          onTap: onOpenProfile,
        ),
        const SizedBox(height: 18),
        const Text(
          'Catatan: nominal hadiah di aplikasi ini masih berupa simulasi.',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}

// KARTU MENU
class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: darkGrey,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          backgroundColor: yellow,
          child: Icon(icon, color: black),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, color: yellow),
        onTap: onTap,
      ),
    );
  }
}

// DAFTAR TUGAS
class TaskListPage extends StatelessWidget {
  final List<TaskItem> tasks;
  final Set<int> acceptedTasks;
  final Function(int) onTakeTask;

  const TaskListPage({
    super.key,
    required this.tasks,
    required this.acceptedTasks,
    required this.onTakeTask,
  });

  String formatRupiah(int amount) {
    return 'Rp${amount.toString().replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (match) => '${match[1]}.',
        )}';
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'TUGAS TERSEDIA',
          style: TextStyle(
            color: yellow,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Pilih aktivitas yang ingin kamu kerjakan.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 18),
        ...tasks.map((task) {
          final alreadyTaken = acceptedTasks.contains(task.id);

          return Card(
            color: darkGrey,
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: yellow,
                        child: Icon(task.icon, color: black),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          task.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    task.description,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Hadiah simulasi: ${formatRupiah(task.reward)}',
                    style: const TextStyle(
                      color: yellow,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            alreadyTaken ? Colors.grey : yellow,
                        foregroundColor: black,
                      ),
                      onPressed: alreadyTaken
                          ? null
                          : () {
                              onTakeTask(task.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Tugas "${task.title}" berhasil diambil.',
                                  ),
                                ),
                              );
                            },
                      child: Text(
                        alreadyTaken ? 'SUDAH DIAMBIL' : 'AMBIL TUGAS',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

// PEKERJAAN SAYA
class JobsPage extends StatelessWidget {
  final List<TaskItem> tasks;
  final Set<int> acceptedTasks;
  final Set<int> completedTasks;
  final Function(int) onComplete;

  const JobsPage({
    super.key,
    required this.tasks,
    required this.acceptedTasks,
    required this.completedTasks,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final myTasks =
        tasks.where((task) => acceptedTasks.contains(task.id)).toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'PEKERJAAN SAYA',
          style: TextStyle(
            color: yellow,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        if (myTasks.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(35),
              child: Column(
                children: [
                  Icon(Icons.work_off, size: 65, color: Colors.white38),
                  SizedBox(height: 12),
                  Text(
                    'Belum ada pekerjaan.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    'Ambil tugas terlebih dahulu di menu Tugas.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ),
          ),
        ...myTasks.map((task) {
          final isCompleted = completedTasks.contains(task.id);

          return Card(
            color: darkGrey,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: Icon(
                isCompleted ? Icons.check_circle : Icons.pending_actions,
                color: isCompleted ? Colors.greenAccent : yellow,
                size: 32,
              ),
              title: Text(
                task.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                isCompleted ? 'Status: Selesai' : 'Status: Sedang dikerjakan',
              ),
              trailing: isCompleted
                  ? const Icon(Icons.verified, color: Colors.greenAccent)
                  : TextButton(
                      onPressed: () {
                        onComplete(task.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Tugas ditandai selesai (simulasi).'),
                          ),
                        );
                      },
                      child: const Text(
                        'SELESAI',
                        style: TextStyle(color: yellow),
                      ),
                    ),
            ),
          );
        }),
        if (myTasks.isNotEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text(
              'Status penyelesaian ini masih simulasi dan belum diverifikasi admin.',
              style: TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ),
      ],
    );
  }
}

// PROFIL
class ProfilePage extends StatelessWidget {
  final int acceptedCount;
  final int completedCount;
  final int balance;

  const ProfilePage({
    super.key,
    required this.acceptedCount,
    required this.completedCount,
    required this.balance,
  });

  String formatRupiah(int amount) {
    return 'Rp${amount.toString().replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (match) => '${match[1]}.',
        )}';
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Center(
          child: CircleAvatar(
            radius: 45,
            backgroundColor: yellow,
            child: Icon(Icons.person, color: black, size: 50),
          ),
        ),
        const SizedBox(height: 14),
        const Center(
          child: Text(
            'MEMBER MG BUZZER',
            style: TextStyle(
              color: yellow,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 25),
        profileInfo(Icons.badge, 'Status Akun', 'Demo Member'),
        profileInfo(Icons.assignment, 'Tugas Diambil', '$acceptedCount tugas'),
        profileInfo(Icons.check_circle, 'Tugas Selesai', '$completedCount tugas'),
        profileInfo(
          Icons.account_balance_wallet,
          'Saldo Simulasi',
          formatRupiah(balance),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: darkGrey,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'Ini masih versi demo. Data akun, saldo, dan pekerjaan belum disimpan ke server dan belum bisa dicairkan.',
            style: TextStyle(color: Colors.white70),
          ),
        ),
      ],
    );
  }

  Widget profileInfo(IconData icon, String title, String value) {
    return Card(
      color: darkGrey,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: yellow),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            color: yellow,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}