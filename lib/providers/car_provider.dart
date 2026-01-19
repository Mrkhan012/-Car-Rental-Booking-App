import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/car_model.dart';
import '../data/mock_data.dart';

final carsProvider = Provider<List<Car>>((ref) {
  return MockData.cars;
});

final availableCarsProvider = Provider<List<Car>>((ref) {
  final cars = ref.watch(carsProvider);
  return cars.where((car) => car.isAvailable).toList();
});

final selectedCarProvider = StateProvider<Car?>((ref) => null);

final carByIdProvider = Provider.family<Car?, String>((ref, id) {
  final cars = ref.watch(carsProvider);
  try {
    return cars.firstWhere((car) => car.id == id);
  } catch (e) {
    return null;
  }
});
