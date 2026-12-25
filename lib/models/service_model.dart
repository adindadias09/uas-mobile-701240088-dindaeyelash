class EyelashService {
  const EyelashService({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.duration = '90–120 menit',
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final String duration;
}
