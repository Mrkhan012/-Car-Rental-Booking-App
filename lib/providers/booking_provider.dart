import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/booking_model.dart';
import '../models/car_model.dart';

class BookingFormState {
  final String customerName;
  final String pickupLocation;
  final String dropoffLocation;
  final DateTime? pickupDate;
  final DateTime? dropoffDate;

  const BookingFormState({
    this.customerName = '',
    this.pickupLocation = '',
    this.dropoffLocation = '',
    this.pickupDate,
    this.dropoffDate,
  });

  BookingFormState copyWith({
    String? customerName,
    String? pickupLocation,
    String? dropoffLocation,
    DateTime? pickupDate,
    DateTime? dropoffDate,
  }) {
    return BookingFormState(
      customerName: customerName ?? this.customerName,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropoffLocation: dropoffLocation ?? this.dropoffLocation,
      pickupDate: pickupDate ?? this.pickupDate,
      dropoffDate: dropoffDate ?? this.dropoffDate,
    );
  }

  bool get isValid {
    return customerName.isNotEmpty &&
        pickupLocation.isNotEmpty &&
        dropoffLocation.isNotEmpty &&
        pickupDate != null &&
        dropoffDate != null &&
        dropoffDate!.isAfter(pickupDate!);
  }

  int get totalDays {
    if (pickupDate == null || dropoffDate == null) return 0;
    return dropoffDate!.difference(pickupDate!).inDays + 1;
  }

  double calculateTotal(double pricePerDay) {
    return totalDays * pricePerDay;
  }
}

class BookingFormNotifier extends StateNotifier<BookingFormState> {
  BookingFormNotifier() : super(const BookingFormState());

  void updateCustomerName(String name) {
    state = state.copyWith(customerName: name);
  }

  void updatePickupLocation(String location) {
    state = state.copyWith(pickupLocation: location);
  }

  void updateDropoffLocation(String location) {
    state = state.copyWith(dropoffLocation: location);
  }

  void updatePickupDate(DateTime date) {
    state = state.copyWith(pickupDate: date);
    // Reset dropoff date if it's before pickup date
    if (state.dropoffDate != null && state.dropoffDate!.isBefore(date)) {
      state = state.copyWith(dropoffDate: date.add(const Duration(days: 1)));
    }
  }

  void updateDropoffDate(DateTime date) {
    state = state.copyWith(dropoffDate: date);
  }

  void reset() {
    state = const BookingFormState();
  }
}

final bookingFormProvider =
    StateNotifierProvider<BookingFormNotifier, BookingFormState>((ref) {
  return BookingFormNotifier();
});

final currentBookingProvider = StateProvider<Booking?>((ref) => null);

class BookingsNotifier extends StateNotifier<List<Booking>> {
  BookingsNotifier() : super([]);

  void addBooking(Booking booking) {
    state = [...state, booking];
  }

  Booking createBooking({
    required Car car,
    required BookingFormState formState,
  }) {
    final booking = Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      car: car,
      customerName: formState.customerName,
      pickupLocation: formState.pickupLocation,
      dropoffLocation: formState.dropoffLocation,
      pickupDate: formState.pickupDate!,
      dropoffDate: formState.dropoffDate!,
      totalPrice: formState.calculateTotal(car.pricePerDay),
      createdAt: DateTime.now(),
    );
    addBooking(booking);
    return booking;
  }
}

final bookingsProvider =
    StateNotifierProvider<BookingsNotifier, List<Booking>>((ref) {
  return BookingsNotifier();
});
