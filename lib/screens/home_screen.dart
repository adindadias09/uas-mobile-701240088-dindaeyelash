import 'package:flutter/material.dart';

import '../widgets/section_title.dart';
import '../services/beauty_api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onBookingTap});

  final VoidCallback onBookingTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final BeautyApiService _apiService = BeautyApiService();

  BeautyQuote? _quote;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadQuote();
  }

  Future<void> _loadQuote() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final result = await _apiService.fetchQuote();

      if (!mounted) return;

      setState(() {
        _quote = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'Kutipan belum dapat dimuat.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        Row(
          children: [
            const CircleAvatar(
              backgroundColor: Color(0xFFF6DCE5),
              child: Icon(
                Icons.remove_red_eye_outlined,
                color: Color(0xFFB85F80),
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'DINDA EYELASH',
                style: TextStyle(
                  letterSpacing: 2,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFFF6DCE5),
                Color(0xFFFFEEF3),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(26),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'BEAUTY BEGINS\nWITH CONFIDENCE',
                style: TextStyle(
                  fontSize: 25,
                  height: 1.2,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF79465A),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Percantik tampilan matamu bersama Dinda Eyelash.',
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: widget.onBookingTap,
                icon: const Icon(Icons.calendar_month),
                label: const Text('Booking sekarang'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionTitle(
          title: 'Selamat datang!',
          subtitle: 'Temukan gaya eyelash yang sesuai denganmu.',
        ),
        const SizedBox(height: 14),
        const Row(
          children: [
            _InfoTile(
              icon: Icons.spa_outlined,
              title: 'Pilihan gaya',
              value: 'Beragam',
            ),
            SizedBox(width: 10),
            _InfoTile(
              icon: Icons.schedule,
              title: 'Jadwal',
              value: 'By booking',
            ),
            SizedBox(width: 10),
            _InfoTile(
              icon: Icons.favorite_border,
              title: 'Look',
              value: 'Your style',
            ),
          ],
        ),
        const SizedBox(height: 28),
        const SectionTitle(
          title: 'Beauty Inspiration',
          subtitle: 'Kutipan inspiratif dari REST API.',
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFF6DCE5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.format_quote,
                size: 32,
                color: Color(0xFFCC7897),
              ),
              const SizedBox(height: 8),
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else if (_error != null)
                Text(_error!)
              else if (_quote != null) ...[
                Text(
                  _quote!.quote,
                  style: const TextStyle(
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '— ${_quote!.author}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFCC7897),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _isLoading ? null : _loadQuote,
                icon: const Icon(Icons.refresh),
                label: const Text('Kutipan lainnya'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionTitle(title: 'Cara pemesanan'),
        const SizedBox(height: 12),
        const _Step(
          number: '1',
          text: 'Pilih model eyelash yang kamu suka.',
        ),
        const _Step(
          number: '2',
          text: 'Isi nama, nomor HP, tanggal, dan jam.',
        ),
        const _Step(
          number: '3',
          text: 'Tunggu konfirmasi dari admin studio.',
        ),
        const SizedBox(height: 20),
        Text(
          'Informasi layanan dan harga pada aplikasi ini masih berupa contoh awal.',
          style: TextStyle(
            color: Colors.brown.shade400,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 15,
            horizontal: 8,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, color: const Color(0xFFCC7897)),
              const SizedBox(height: 7),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      );
}

class _Step extends StatelessWidget {
  const _Step({
    required this.number,
    required this.text,
  });

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: const Color(0xFFF6DCE5),
              child: Text(
                number,
                style: const TextStyle(
                  color: Color(0xFF9D526F),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(text)),
          ],
        ),
      );
}
