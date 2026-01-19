import 'car_model.dart';

class Booking {
  final String id;
  final Car car;
  final String customerName;
  final String pickupLocation;
  final String dropoffLocation;
  final DateTime pickupDate;
  final DateTime dropoffDate;
  final double totalPrice;
  final DateTime createdAt;

  const Booking({
    required this.id,
    required this.car,
    required this.customerName,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.pickupDate,
    required this.dropoffDate,
    required this.totalPrice,
    required this.createdAt,
  });

  int get totalDays {
    return dropoffDate.difference(pickupDate).inDays + 1;
  }
}
