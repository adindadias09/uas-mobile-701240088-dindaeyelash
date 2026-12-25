// Model untuk menyimpan detail setiap layanan dalam transaksi booking.
class BookingServiceItem {
  const BookingServiceItem({
    required this.serviceId,
    required this.serviceName,
    required this.price,
    required this.quantity,
  });

  final String serviceId;
  final String serviceName;
  final int price;
  final int quantity;

  int get subtotal => price * quantity;

  Map<String, dynamic> toMap() {
    return {
      'serviceId': serviceId,
      'serviceName': serviceName,
      'price': price,
      'quantity': quantity,
    };
  }

  factory BookingServiceItem.fromMap(Map<String, dynamic> map) {
    return BookingServiceItem(
      serviceId: map['serviceId'] ?? '',
      serviceName: map['serviceName'] ?? '',
      price: (map['price'] as num?)?.toInt() ?? 0,
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
    );
  }
}

class Booking {
  Booking({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.serviceId,
    required this.serviceName,
    required this.date,
    required this.time,
    this.notes = '',
    this.status = 'Menunggu konfirmasi',
    this.serviceItems = const [],
    this.totalPrice = 0,
  });

  final String id;
  String customerName;
  String phone;
  String serviceId;
  String serviceName;
  DateTime date;
  String time;
  String notes;
  String status;

  List<BookingServiceItem> serviceItems;
  int totalPrice;

  String get displayServiceName {
    if (serviceItems.isEmpty) return serviceName;

    return serviceItems
        .map((item) => item.quantity > 1
            ? '${item.serviceName} (${item.quantity}x)'
            : item.serviceName)
        .join(', ');
  }
}
