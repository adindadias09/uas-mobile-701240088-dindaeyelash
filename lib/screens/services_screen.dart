import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/section_title.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  String formatRupiah(int price) {
    return 'Rp${price.toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (m) => '.',
        )}';
  }

  String? imageFor(String name) {
    const images = {
      'Classic': 'assets/images/classic.jpeg',
      'Cat Eye': 'assets/images/cat_eye.jpeg',
      'Doll': 'assets/images/doll.jpeg',
      'Hybrid': 'assets/images/hybrid.jpeg',
      'Mega Volume': 'assets/images/mega_volume.jpeg',
      'Volume': 'assets/images/volume.jpeg',
      'Anime': 'assets/images/anime.jpeg',
      'Wispy': 'assets/images/wispy.jpeg',
    };

    return images[name];
  }

  void showServiceDetail(
    BuildContext context,
    dynamic service,
  ) {
    final image = imageFor(service.name);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(22),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 45,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                if (image != null)
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        image,
                        width: 220,
                        height: 220,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                const SizedBox(height: 18),
                Text(
                  service.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(service.description),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      color: Color(0xFFCC7897),
                    ),
                    const SizedBox(width: 8),
                    Text('Durasi: ${service.duration}'),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  formatRupiah(service.price),
                  style: const TextStyle(
                    color: Color(0xFFB85F80),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      context.read<CartProvider>().addService(service);
                      Navigator.pop(sheetContext);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${service.name} ditambahkan ke keranjang.',
                          ),
                          backgroundColor: const Color(0xFFB85F80),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart_outlined),
                    label: const Text('Tambah ke Keranjang'),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final services = context.watch<BookingProvider>().services;

    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const SectionTitle(
          title: 'Pilihan Layanan',
          subtitle: 'Temukan tampilan eyelash favoritmu.',
        ),
        const SizedBox(height: 18),
        ...services.map((service) {
          final image = imageFor(service.name);

          return Card(
            color: Colors.white,
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 18),
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (image != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: Center(
                      child: SizedBox(
                        width: 180,
                        height: 180,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            image,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: const Color(0xFFF9E6ED),
                                child: const Icon(
                                  Icons.image_not_supported_outlined,
                                  size: 45,
                                  color: Color(0xFFB85F80),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    height: 100,
                    color: const Color(0xFFF9E6ED),
                    child: const Center(
                      child: Icon(
                        Icons.spa_outlined,
                        size: 42,
                        color: Color(0xFFB85F80),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        service.description,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            formatRupiah(service.price),
                            style: const TextStyle(
                              color: Color(0xFFB85F80),
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            service.duration,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                showServiceDetail(context, service);
                              },
                              child: const Text('Detail'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton(
                              onPressed: () {
                                context
                                    .read<CartProvider>()
                                    .addService(service);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${service.name} ditambahkan ke keranjang.',
                                    ),
                                    backgroundColor: const Color(0xFFB85F80),
                                  ),
                                );
                              },
                              child: const Text('Tambah'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
