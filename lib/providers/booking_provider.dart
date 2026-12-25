import 'dart:async';
// Provider untuk mengelola layanan dan jumlah item dalam keranjang.
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/booking_model.dart';
import '../models/service_model.dart';

class BookingProvider extends ChangeNotifier {
  BookingProvider() {
    _authSubscription =
        FirebaseAuth.instance.authStateChanges().listen(_onAuthChanged);
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  StreamSubscription<User?>? _authSubscription;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>?
      _bookingsSubscription;

  final List<Booking> _bookings = [];

  String? errorMessage;

  List<Booking> get bookings => List.unmodifiable(_bookings);

  final List<EyelashService> services = const [
    EyelashService(
      id: 'svc1',
      name: 'Classic',
      description: 'Tampilan bulu mata natural dan sederhana.',
      price: 50000,
    ),
    EyelashService(
      id: 'svc2',
      name: 'Cat Eye',
      description: 'Tampilan mata lebih panjang dan tegas.',
      price: 55000,
    ),
    EyelashService(
      id: 'svc3',
      name: 'Doll',
      description: 'Tampilan mata lebih bulat dan manis.',
      price: 55000,
    ),
    EyelashService(
      id: 'svc4',
      name: 'Hybrid',
      description: 'Perpaduan tampilan natural dan volume.',
      price: 60000,
    ),
    EyelashService(
      id: 'svc5',
      name: 'Mega Volume',
      description: 'Tampilan bulu mata lebih tebal dan bervolume.',
      price: 60000,
    ),
    EyelashService(
      id: 'svc6',
      name: 'Volume',
      description: 'Tampilan bulu mata lebih penuh.',
      price: 60000,
    ),
    EyelashService(
      id: 'svc7',
      name: 'Anime',
      description: 'Tampilan bulu mata dengan efek anime.',
      price: 70000,
    ),
    EyelashService(
      id: 'svc8',
      name: 'Wispy',
      description: 'Tampilan bulu mata bertekstur dan lentik.',
      price: 70000,
    ),
    EyelashService(
      id: 'svc10',
      name: 'Eyelash Removal',
      description: 'Layanan pelepasan eyelash extension.',
      price: 30000,
    ),
  ];

  void _onAuthChanged(User? user) {
    _bookingsSubscription?.cancel();
    _bookings.clear();
    errorMessage = null;
    notifyListeners();

    if (user == null) return;

    _bookingsSubscription = _firestore
        .collection('bookings')
        .where('userId', isEqualTo: user.uid)
        .snapshots()
        .listen(
      (snapshot) {
        _bookings
          ..clear()
          ..addAll(
            snapshot.docs.map((doc) {
              return _bookingFromMap(doc.id, doc.data());
            }),
          );

        notifyListeners();
      },
      onError: (error) {
        errorMessage = error.toString();
        notifyListeners();
      },
    );
  }

  Map<String, dynamic> _bookingToMap(
    Booking booking,
    String userId,
  ) {
    return {
      'userId': userId,
      'customerName': booking.customerName,
      'phone': booking.phone,
      'serviceId': booking.serviceId,
      'serviceName': booking.serviceName,
      'serviceItems': booking.serviceItems.map((item) => item.toMap()).toList(),
      'totalPrice': booking.totalPrice,
      'date': booking.date.toIso8601String(),
      'time': booking.time,
      'notes': booking.notes,
      'status': booking.status,
    };
  }

  Booking _bookingFromMap(
    String id,
    Map<String, dynamic> data,
  ) {
    final rawItems = data['serviceItems'];

    final serviceItems = rawItems is List
        ? rawItems
            .whereType<Map>()
            .map(
              (item) => BookingServiceItem.fromMap(
                Map<String, dynamic>.from(item),
              ),
            )
            .toList()
        : <BookingServiceItem>[];

    final rawDate = data['date'];
    final date = rawDate is Timestamp
        ? rawDate.toDate()
        : DateTime.tryParse(rawDate?.toString() ?? '') ?? DateTime.now();

    return Booking(
      id: id,
      customerName: data['customerName'] ?? '',
      phone: data['phone'] ?? '',
      serviceId: data['serviceId'] ?? '',
      serviceName: data['serviceName'] ?? '',
      date: date,
      time: data['time'] ?? '',
      notes: data['notes'] ?? '',
      status: data['status'] ?? 'Menunggu konfirmasi',
      serviceItems: serviceItems,
      totalPrice: (data['totalPrice'] as num?)?.toInt() ?? 0,
    );
  }

  // ID dokumen dibuat otomatis oleh Firestore.
  Future<void> addBooking(Booking booking) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      errorMessage = 'Silakan login terlebih dahulu.';
      notifyListeners();
      return;
    }

    try {
      errorMessage = null;

      final docRef = _firestore.collection('bookings').doc();

      await docRef.set(
        _bookingToMap(booking, user.uid),
      );
    } catch (e) {
      errorMessage = 'Gagal menyimpan booking: $e';
      notifyListeners();
    }
  }

  Future<void> updateBooking(Booking updated) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      errorMessage = 'Silakan login terlebih dahulu.';
      notifyListeners();
      return;
    }

    try {
      errorMessage = null;

      await _firestore
          .collection('bookings')
          .doc(updated.id)
          .update(_bookingToMap(updated, user.uid));
    } catch (e) {
      errorMessage = 'Gagal mengubah booking: $e';
      notifyListeners();
    }
  }

  Future<void> deleteBooking(String id) async {
    try {
      errorMessage = null;

      await _firestore.collection('bookings').doc(id).delete();
    } catch (e) {
      errorMessage = 'Gagal menghapus booking: $e';
      notifyListeners();
    }
  }

  Future<void> updateStatus(String id, String status) async {
    try {
      errorMessage = null;

      await _firestore.collection('bookings').doc(id).update({
        'status': status,
      });
    } catch (e) {
      errorMessage = 'Gagal memperbarui status: $e';
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _bookingsSubscription?.cancel();
    super.dispose();
  }
}
