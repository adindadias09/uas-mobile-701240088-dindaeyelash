import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/section_title.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text(
          'Apakah kamu yakin ingin logout dari Dinda Eyelash?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB85F80),
              foregroundColor: Colors.white,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await FirebaseAuth.instance.signOut();
      } catch (e) {
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal logout: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const SectionTitle(title: 'Akun Saya'),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF6DCE5),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 32,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  size: 36,
                  color: Color(0xFFB85F80),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Pengguna Dinda Eyelash',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                user?.email ?? 'Email tidak tersedia',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 48,
          child: ElevatedButton.icon(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
            label: const Text('Logout / Keluar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB85F80),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),
        const SectionTitle(title: 'Tentang Dinda Eyelash'),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFFF6DCE5),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.remove_red_eye_outlined,
                  size: 36,
                  color: Color(0xFFB85F80),
                ),
              ),
              SizedBox(height: 12),
              Text(
                'DINDA EYELASH',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Beauty begins with confidence.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const ListTile(
          leading: Icon(Icons.location_on_outlined),
          title: Text('Lokasi'),
          subtitle: Text(
            'Jl. H. Ibrahim, Kota Jambi (perlu verifikasi alamat lengkap).',
          ),
        ),
        const ListTile(
          leading: Icon(Icons.access_time),
          title: Text('Jam operasional'),
          subtitle: Text(
            'Informasi jam operasional perlu disesuaikan dengan website/pemilik.',
          ),
        ),
        const ListTile(
          leading: Icon(Icons.chat_outlined),
          title: Text('Kontak'),
          subtitle: Text(
            'Tambahkan nomor WhatsApp dan Instagram resmi.',
          ),
        ),
      ],
    );
  }
}
