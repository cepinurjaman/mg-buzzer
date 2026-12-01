import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MgBuzzer());
}

class MgBuzzer extends StatelessWidget {
  const MgBuzzer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MG BUZZER',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
        ),
        useMaterial3: true,
      ),
      home: const FirebaseInitializer(),
    );
  }
}

class FirebaseInitializer extends StatefulWidget {
  const FirebaseInitializer({super.key});

  @override
  State<FirebaseInitializer> createState() =>
      _FirebaseInitializerState();
}

class _FirebaseInitializerState
    extends State<FirebaseInitializer> {

  late final Future<void> initialization;

  @override
  void initState() {
    super.initState();
    initialization = Firebase.initializeApp();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: initialization,
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 55,
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Firebase gagal diinisialisasi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return const AuthGate();
      },
    );
  }
}

void msg(BuildContext c, String s) => ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(s)));

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) => StreamBuilder<User?>(
    stream: FirebaseAuth.instance.authStateChanges(),
    builder: (_, s) {
      if (s.connectionState == ConnectionState.waiting) return const Scaffold(body: Center(child: CircularProgressIndicator()));
      return s.data == null ? const LoginPage() : const HomePage();
    },
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final pass = TextEditingController();
  final name = TextEditingController();

  bool register = false;
  bool busy = false;

  Future<void> go() async {
    if (email.text.trim().isEmpty ||
        pass.text.length < 6) {
      msg(context, 'Isi email dan password minimal 6 karakter.');
      return;
    }

    if (register && name.text.trim().isEmpty) {
      msg(context, 'Nama wajib diisi.');
      return;
    }

    setState(() => busy = true);

    try {
      if (register) {
        final cred = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: email.text.trim(),
          password: pass.text,
        );

        await FirebaseFirestore.instance
            .collection('users')
            .doc(cred.user!.uid)
            .set({
          'name': name.text.trim(),
          'email': email.text.trim(),
          'role': 'member',
          'balance': 0,
          'createdAt': FieldValue.serverTimestamp(),
        });
      } else {
        await FirebaseAuth.instance
            .signInWithEmailAndPassword(
          email: email.text.trim(),
          password: pass.text,
        );
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        msg(context, e.message ?? e.code);
      }
    } catch (e) {
      if (mounted) {
        msg(context, 'Gagal: $e');
      }
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.campaign,
                    size: 52,
                    color: Colors.amber,
                  ),

                  const Text(
                    'MG BUZZER',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  if (register)
                    TextField(
                      controller: name,
                      decoration: const InputDecoration(
                        labelText: 'Nama',
                        border: OutlineInputBorder(),
                      ),
                    ),

                  if (register)
                    const SizedBox(height: 10),

                  TextField(
                    controller: email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: pass,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  FilledButton(
                    onPressed: busy ? null : go,
                    child: Text(
                      busy
                          ? 'Memproses...'
                          : register
                              ? 'DAFTAR'
                              : 'MASUK',
                    ),
                  ),

                  TextButton(
                    onPressed: busy
                        ? null
                        : () {
                            setState(() {
                              register = !register;
                            });
                          },
                    child: Text(
                      register
                          ? 'Sudah punya akun? Masuk'
                          : 'Belum punya akun? Daftar',
                    ),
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

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final u = FirebaseAuth.instance.currentUser!;
    return StreamBuilder<DocumentSnapshot<Map<String,dynamic>>>(
      stream: FirebaseFirestore.instance.collection('users').doc(u.uid).snapshots(),
      builder: (context, s) {
        if (s.hasError) return Scaffold(body: Center(child: Text('Profil error: ${s.error}')));
        if (!s.hasData) return const Scaffold(body: Center(child: CircularProgressIndicator()));
        final d = s.data!.data() ?? {};
        final admin = d['role'] == 'admin';
        return Scaffold(
          appBar: AppBar(title: const Text('MG BUZZER'), actions: [IconButton(onPressed: () => FirebaseAuth.instance.signOut(), icon: const Icon(Icons.logout))]),
          body: ListView(padding: const EdgeInsets.all(14), children: [
            Card(child: ListTile(title: Text('Halo, ${d['name'] ?? u.email ?? 'Member'}'), subtitle: Text('Saldo reward: Rp ${d['balance'] ?? 0}  •  ${admin ? 'Admin' : 'Member'}'))),
            if (admin) const AdminPanel() else const MemberPanel(),
            const Padding(padding: EdgeInsets.all(12), child: Text('Kontak yang dimasukkan harus berasal dari orang yang secara jelas setuju menerima promosi. Sampaikan identitas dan tujuan secara jujur serta hormati permintaan berhenti dihubungi.', style: TextStyle(fontSize: 12, color: Colors.black54))),
          ]),
        );
      },
    );
  }
}

class MemberPanel extends StatefulWidget {
  const MemberPanel({super.key});
  @override
  State<MemberPanel> createState() => _MemberPanelState();
}
class _MemberPanelState extends State<MemberPanel> {
  bool busy = false;
  Future<void> claim() async {
    setState(() => busy = true);
    final uid = FirebaseAuth.instance.currentUser!.uid;
    try {
      final db = FirebaseFirestore.instance;
      final q = await db.collection('tasks').where('status', isEqualTo: 'available').limit(10).get();
      String? result;
      for (final item in q.docs) {
        final taskRef = item.reference;
        final targetRef = db.collection('targets').doc(item.data()['targetId']);
        try {
          await db.runTransaction((tx) async {
            final a = await tx.get(taskRef);
            if (!a.exists || a.data()?['status'] != 'available') throw StateError('Sudah diambil.');
            tx.update(taskRef, {'status':'assigned','assignedTo':uid,'assignedAt':FieldValue.serverTimestamp()});
            tx.update(targetRef, {'status':'assigned','assignedTo':uid,'assignedAt':FieldValue.serverTimestamp()});
          });
          result = item.id; break;
        } catch (_) {}
      }
      if (mounted) msg(context, result == null ? 'Belum ada tugas tersedia. Coba lagi nanti.' : 'Satu tugas berhasil diberikan kepada akunmu.');
    } catch (e) { if (mounted) msg(context, 'Gagal mengambil tugas: $e'); }
    finally { if (mounted) setState(() => busy = false); }
  }
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final stream = FirebaseFirestore.instance.collection('tasks').where('assignedTo', isEqualTo: uid).where('status', whereIn: ['assigned','submitted']).snapshots();
    return Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('TUGAS PROMOSI', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const Text('Tekan tombol untuk mengambil satu kontak yang belum ditugaskan kepada member lain.'),
      const SizedBox(height: 10),
      FilledButton.icon(onPressed: busy ? null : claim, icon: const Icon(Icons.add_task), label: Text(busy ? 'Memproses...' : 'AMBIL SATU TUGAS')),
      const Divider(),
      const Text('TUGAS SAYA', style: TextStyle(fontWeight: FontWeight.bold)),
      StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(stream: stream, builder: (context, s) {
        if (s.hasError) return Text('Error: ${s.error}');
        if (!s.hasData) return const LinearProgressIndicator();
        if (s.data!.docs.isEmpty) return const Text('Belum ada tugas.');
        return Column(children: s.data!.docs.map((t) => TargetCard(taskId: t.id)).toList());
      }),
      const Divider(),
      const Text('RIWAYAT LAPORAN', style: TextStyle(fontWeight: FontWeight.bold)),
      MyReports(),
    ])));
  }
}

class TargetCard extends StatelessWidget {
  const TargetCard({super.key, required this.taskId});
  final String taskId;
  @override
  Widget build(BuildContext context) => StreamBuilder<DocumentSnapshot<Map<String,dynamic>>>(
    stream: FirebaseFirestore.instance.collection('targets').doc(taskId).snapshots(),
    builder: (context, s) {
      if (!s.hasData) return const ListTile(title: Text('Memuat kontak...'));
      final d = s.data!.data();
      if (d == null) return const ListTile(title: Text('Kontak tidak tersedia.'));
      final phone = (d['phone'] ?? '').toString(), status = (d['status'] ?? '').toString();
      return Card(color: Colors.amber.shade50, child: Padding(padding: const EdgeInsets.all(10), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(d['label'] ?? 'Kontak', style: const TextStyle(fontWeight: FontWeight.bold)),
        SelectableText(phone),
        Text('Status: $status'),
        OutlinedButton.icon(onPressed: phone.isEmpty ? null : () async {
          final n = phone.replaceAll(RegExp(r'[^0-9]'), '');
          final uri = Uri.parse('https://wa.me/$n');
          if (!await launchUrl(uri, mode: LaunchMode.externalApplication) && context.mounted) msg(context, 'WhatsApp tidak dapat dibuka.');
        }, icon: const Icon(Icons.chat), label: const Text('BUKA WHATSAPP')),
        if (status == 'assigned') ProofButton(taskId: taskId),
      ])));
    },
  );
}

class ProofButton extends StatefulWidget {
  const ProofButton({super.key, required this.taskId});
  final String taskId;
  @override
  State<ProofButton> createState() => _ProofButtonState();
}
class _ProofButtonState extends State<ProofButton> {
  bool busy = false;
  Future<void> send() async {
    setState(() => busy = true);
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final f = await ImagePicker().pickVideo(source: ImageSource.gallery);
      if (f == null) return;
      final name = '${DateTime.now().millisecondsSinceEpoch}_${f.name.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_')}';
      final ref = FirebaseStorage.instance.ref('reports/$uid/$name');
      await ref.putData(await f.readAsBytes(), SettableMetadata(contentType: 'video/mp4'));
      final url = await ref.getDownloadURL();
      final db = FirebaseFirestore.instance;
      await db.collection('reports').add({'taskId':widget.taskId,'memberId':uid,'videoUrl':url,'status':'pending','createdAt':FieldValue.serverTimestamp()});
      await db.collection('tasks').doc(widget.taskId).update({'status':'submitted','submittedAt':FieldValue.serverTimestamp()});
      if (mounted) msg(context, 'Bukti berhasil dikirim.');
    } catch (e) { if (mounted) msg(context, 'Upload gagal: $e'); }
    finally { if (mounted) setState(() => busy = false); }
  }
  @override
  Widget build(BuildContext context) => FilledButton.tonalIcon(onPressed: busy ? null : send, icon: const Icon(Icons.video_library), label: Text(busy ? 'Mengunggah...' : 'KIRIM SCREEN RECORDING'));
}

class MyReports extends StatelessWidget {
  const MyReports({super.key});
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(
      stream: FirebaseFirestore.instance.collection('reports').where('memberId',isEqualTo:uid).orderBy('createdAt',descending:true).snapshots(),
      builder: (context,s) {
        if (s.hasError) return Text('Error: ${s.error}');
        if (!s.hasData) return const LinearProgressIndicator();
        if (s.data!.docs.isEmpty) return const Text('Belum ada laporan.');
        return Column(children: s.data!.docs.map((d) => ListTile(title: Text('Tugas ${d['taskId']}'), subtitle: Text('Status: ${d['status']}'))).toList());
      },
    );
  }
}

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});
  @override
  State<AdminPanel> createState() => _AdminPanelState();
}
class _AdminPanelState extends State<AdminPanel> {
  final label = TextEditingController(), phone = TextEditingController();
  bool consent = false, busy = false;
  Future<void> add() async {
    if (label.text.trim().isEmpty || phone.text.trim().isEmpty || !consent) { msg(context, 'Isi label, nomor, dan konfirmasi persetujuan pemilik nomor.'); return; }
    setState(() => busy = true);
    try {
      final db = FirebaseFirestore.instance;
      final existing = await db.collection('targets').where('phone', isEqualTo: phone.text.trim()).limit(1).get();
      if (existing.docs.isNotEmpty) { if (mounted) msg(context, 'Nomor ini sudah pernah dimasukkan.'); return; }
      final ref = db.collection('targets').doc();
      final batch = db.batch();
      batch.set(ref, {'label':label.text.trim(),'phone':phone.text.trim(),'consentConfirmed':true,'status':'available','assignedTo':null,'createdAt':FieldValue.serverTimestamp()});
      batch.set(db.collection('tasks').doc(ref.id), {'targetId':ref.id,'status':'available','assignedTo':null,'createdAt':FieldValue.serverTimestamp()});
      await batch.commit(); label.clear(); phone.clear(); setState(() => consent = false);
      if (mounted) msg(context, 'Kontak dan tugas ditambahkan.');
    } catch (e) { if (mounted) msg(context, 'Gagal: $e'); }
    finally { if (mounted) setState(() => busy = false); }
  }
  Future<void> review(QueryDocumentSnapshot<Map<String,dynamic>> r, bool approve) async {
    try {
      final db = FirebaseFirestore.instance;
      final d = r.data();
      final task = db.collection('tasks').doc(d['taskId']);
      final user = db.collection('users').doc(d['memberId']);
      await db.runTransaction((tx) async {
        final rs = await tx.get(r.reference), ts = await tx.get(task), us = await tx.get(user);
        if (!rs.exists || !ts.exists || !us.exists || rs.data()?['status'] != 'pending') throw StateError('Laporan tidak lagi menunggu.');
        tx.update(r.reference, {'status':approve?'approved':'rejected','reviewedAt':FieldValue.serverTimestamp()});
        tx.update(task, {'status':approve?'completed':'rejected','reviewedAt':FieldValue.serverTimestamp()});
        if (approve) tx.update(user, {'balance':FieldValue.increment(1000)});
      });
      if (mounted) msg(context, approve ? 'Disetujui. Reward uji Rp1.000 ditambahkan.' : 'Laporan ditolak.');
    } catch (e) { if (mounted) msg(context, 'Review gagal: $e'); }
  }
  @override
  void dispose() { label.dispose(); phone.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final reports = FirebaseFirestore.instance.collection('reports').where('status',isEqualTo:'pending').orderBy('createdAt').snapshots();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('ADMIN — TAMBAH KONTAK YANG SETUJU', style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(controller: label, decoration: const InputDecoration(labelText:'Nama / label kontak')),
        TextField(controller: phone, keyboardType:TextInputType.phone, decoration: const InputDecoration(labelText:'Nomor WhatsApp')),
        CheckboxListTile(value:consent,onChanged:(v)=>setState(()=>consent=v??false),title:const Text('Pemilik nomor setuju menerima promosi.'),contentPadding:EdgeInsets.zero),
        FilledButton(onPressed:busy?null:add,child:Text(busy?'Menyimpan...':'TAMBAH KONTAK')),
      ]))),
      Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('LAPORAN MENUNGGU REVIEW', style: TextStyle(fontWeight: FontWeight.bold)),
        StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(stream:reports,builder:(context,s) {
          if (s.hasError) return Text('Error: ${s.error}');
          if (!s.hasData) return const LinearProgressIndicator();
          if (s.data!.docs.isEmpty) return const Text('Tidak ada laporan menunggu.');
          return Column(children:s.data!.docs.map((r) {
            final d=r.data();
            return ListTile(title:Text('Member: ${d['memberId']}'),subtitle:Text('Tugas: ${d['taskId']}'),trailing:Wrap(spacing:0,children:[
              IconButton(icon:const Icon(Icons.play_circle),onPressed:() async { final u=Uri.tryParse(d['videoUrl']??''); if(u!=null) await launchUrl(u,mode:LaunchMode.externalApplication); }),
              IconButton(icon:const Icon(Icons.close,color:Colors.red),onPressed:()=>review(r,false)),
              IconButton(icon:const Icon(Icons.check,color:Colors.green),onPressed:()=>review(r,true)),
            ]));
          }).toList());
        }),
      ]))),
    ]);
  }
}