import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';
import '../widgets/section_title.dart';

// Halaman untuk menampilkan riwayat transaksi booking pelanggan.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  String formatRupiah(int price) {
    return 'Rp${price.toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (m) => '.',
        )}';
  }

  Future<void> _confirmDelete(BuildContext context, String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus booking?'),
        content: const Text(
          'Data booking ini akan dihapus secara permanen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<BookingProvider>().deleteBooking(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingProvider>().bookings;

    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const SectionTitle(
          title: 'Riwayat Booking',
          subtitle: 'Pantau semua pengajuan jadwal perawatan kamu.',
        ),
        const SizedBox(height: 18),
        if (bookings.isEmpty)
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.event_busy,
                  size: 48,
                  color: Color(0xFFCC7897),
                ),
                SizedBox(height: 10),
                Text(
                  'Belum ada booking',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('Booking yang kamu buat akan tampil di sini.'),
              ],
            ),
          )
        else
          ...bookings.map(
            (booking) => Card(
              color: Colors.white,
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.spa_outlined,
                          color: Color(0xFFCC7897),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            booking.displayServiceName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Hapus booking',
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                          onPressed: () => _confirmDelete(context, booking.id),
                        ),
                      ],
                    ),
                    const Divider(),
                    Text('Nama: ${booking.customerName}'),
                    Text('WhatsApp: ${booking.phone}'),
                    const SizedBox(height: 6),
                    Text(
                      'Tanggal: ${booking.date.day}/${booking.date.month}/${booking.date.year}',
                    ),
                    Text('Jam: ${booking.time}'),
                    if (booking.notes.isNotEmpty)
                      Text('Catatan: ${booking.notes}'),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Harga',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          booking.totalPrice > 0
                              ? formatRupiah(booking.totalPrice)
                              : 'Belum tersedia',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFCC7897),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Chip(
                        label: Text(booking.status),
                        backgroundColor: const Color(0xFFFCE4EC),
                        side: BorderSide.none,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
