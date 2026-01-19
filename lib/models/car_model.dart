class Car {
  final String id;
  final String name;
  final String brand;
  final String imageUrl;
  final double pricePerDay;
  final int seats;
  final String transmission;
  final String fuelType;
  final double rating;
  final bool isAvailable;
  final String description;
  final List<String> features;

  const Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.pricePerDay,
    required this.seats,
    required this.transmission,
    required this.fuelType,
    required this.rating,
    required this.isAvailable,
    required this.description,
    required this.features,
  });
}
