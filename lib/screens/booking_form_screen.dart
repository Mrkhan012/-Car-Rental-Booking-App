import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../models/car_model.dart';
import '../providers/booking_provider.dart';
import '../data/mock_data.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_container.dart';
import '../widgets/glass_text_field.dart';
import '../widgets/glass_dropdown.dart';
import '../widgets/glass_button.dart';
import '../theme/app_colors.dart';
import 'booking_confirmation_screen.dart';

class BookingFormScreen extends ConsumerStatefulWidget {
  final Car car;

  const BookingFormScreen({super.key, required this.car});

  @override
  ConsumerState<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends ConsumerState<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  DateTime? _pickupDate;
  DateTime? _dropoffDate;
  String? _pickupLocation;
  String? _dropoffLocation;

  @override
  void initState() {
    super.initState();
    // Reset form state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(bookingFormProvider.notifier).reset();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isPickup) async {
    final DateTime now = DateTime.now();
    final DateTime initialDate = isPickup
        ? (_pickupDate ?? now)
        : (_dropoffDate ?? _pickupDate?.add(const Duration(days: 1)) ?? now);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: isPickup ? now : (_pickupDate ?? now),
      lastDate: now.add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: AppColors.cardBackground,
              onSurface: Colors.white,
            ),
            dialogTheme: const DialogThemeData(
              backgroundColor: AppColors.darkBackground,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isPickup) {
          _pickupDate = picked;
          ref.read(bookingFormProvider.notifier).updatePickupDate(picked);
          // Reset dropoff if it's before pickup
          if (_dropoffDate != null && _dropoffDate!.isBefore(picked)) {
            _dropoffDate = picked.add(const Duration(days: 1));
            ref.read(bookingFormProvider.notifier).updateDropoffDate(_dropoffDate!);
          }
        } else {
          _dropoffDate = picked;
          ref.read(bookingFormProvider.notifier).updateDropoffDate(picked);
        }
      });
    }
  }

  void _handleBooking() {
    if (!_formKey.currentState!.validate()) return;

    if (_pickupDate == null || _dropoffDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select pickup and drop-off dates'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_pickupLocation == null || _dropoffLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select pickup and drop-off locations'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // Update form state
    ref.read(bookingFormProvider.notifier).updateCustomerName(_nameController.text);
    ref.read(bookingFormProvider.notifier).updatePickupLocation(_pickupLocation!);
    ref.read(bookingFormProvider.notifier).updateDropoffLocation(_dropoffLocation!);

    final formState = ref.read(bookingFormProvider);

    // Create booking
    final booking = ref.read(bookingsProvider.notifier).createBooking(
          car: widget.car,
          formState: formState,
        );

    // Set current booking
    ref.read(currentBookingProvider.notifier).state = booking;

    // Navigate to confirmation
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => BookingConfirmationScreen(booking: booking),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');
    final totalDays = _pickupDate != null && _dropoffDate != null
        ? _dropoffDate!.difference(_pickupDate!).inDays + 1
        : 0;
    final totalPrice = totalDays * widget.car.pricePerDay;

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: GlassContainer(
                        padding: const EdgeInsets.all(12),
                        borderRadius: 14,
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'Book Your Ride',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              // Form Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Car Summary
                        GlassContainer(
                          padding: const EdgeInsets.all(16),
                          borderRadius: 20,
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  widget.car.imageUrl,
                                  width: 100,
                                  height: 70,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 100,
                                      height: 70,
                                      color: Colors.grey.withValues(alpha: 0.3),
                                      child: const Icon(
                                        Icons.directions_car,
                                        color: Colors.white54,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.car.brand,
                                      style: TextStyle(
                                        color: AppColors.primary,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      widget.car.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '\$${widget.car.pricePerDay.toStringAsFixed(0)} / day',
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 0.7),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Customer Name
                        const Text(
                          'Personal Details',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GlassTextField(
                          controller: _nameController,
                          hintText: 'Full Name',
                          prefixIcon: Icons.person_outline,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        // Dates
                        const Text(
                          'Rental Period',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => _selectDate(context, true),
                                child: GlassContainer(
                                  padding: const EdgeInsets.all(16),
                                  borderRadius: 16,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.calendar_today_outlined,
                                            color: Colors.white.withValues(alpha: 0.7),
                                            size: 18,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Pickup',
                                            style: TextStyle(
                                              color: Colors.white.withValues(alpha: 0.7),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        _pickupDate != null
                                            ? dateFormat.format(_pickupDate!)
                                            : 'Select Date',
                                        style: TextStyle(
                                          color: _pickupDate != null
                                              ? Colors.white
                                              : Colors.white.withValues(alpha: 0.5),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => _selectDate(context, false),
                                child: GlassContainer(
                                  padding: const EdgeInsets.all(16),
                                  borderRadius: 16,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.calendar_today_outlined,
                                            color: Colors.white.withValues(alpha: 0.7),
                                            size: 18,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Drop-off',
                                            style: TextStyle(
                                              color: Colors.white.withValues(alpha: 0.7),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        _dropoffDate != null
                                            ? dateFormat.format(_dropoffDate!)
                                            : 'Select Date',
                                        style: TextStyle(
                                          color: _dropoffDate != null
                                              ? Colors.white
                                              : Colors.white.withValues(alpha: 0.5),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        // Locations
                        const Text(
                          'Pickup & Drop-off Location',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GlassDropdown<String>(
                          value: _pickupLocation,
                          items: MockData.locations,
                          hintText: 'Pickup Location',
                          prefixIcon: Icons.location_on_outlined,
                          itemLabel: (item) => item,
                          onChanged: (value) {
                            setState(() => _pickupLocation = value);
                          },
                        ),
                        const SizedBox(height: 12),
                        GlassDropdown<String>(
                          value: _dropoffLocation,
                          items: MockData.locations,
                          hintText: 'Drop-off Location',
                          prefixIcon: Icons.flag_outlined,
                          itemLabel: (item) => item,
                          onChanged: (value) {
                            setState(() => _dropoffLocation = value);
                          },
                        ),
                        const SizedBox(height: 24),
                        // Price Summary
                        if (totalDays > 0) ...[
                          const Text(
                            'Price Summary',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          GlassContainer(
                            padding: const EdgeInsets.all(20),
                            borderRadius: 16,
                            child: Column(
                              children: [
                                _buildPriceRow(
                                  'Daily Rate',
                                  '\$${widget.car.pricePerDay.toStringAsFixed(0)}',
                                ),
                                const SizedBox(height: 12),
                                _buildPriceRow(
                                  'Number of Days',
                                  '$totalDays days',
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  child: Divider(color: Colors.white24),
                                ),
                                _buildPriceRow(
                                  'Total Amount',
                                  '\$${totalPrice.toStringAsFixed(0)}',
                                  isTotal: true,
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      // Bottom Confirm Button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              AppColors.darkBackground.withValues(alpha: 0.8),
              AppColors.darkBackground,
            ],
          ),
        ),
        child: SafeArea(
          child: GlassButton(
            text: 'Confirm Booking',
            icon: Icons.check_circle_outline,
            onPressed: _handleBooking,
          ),
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isTotal ? Colors.white : Colors.white.withValues(alpha: 0.7),
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: isTotal ? AppColors.primary : Colors.white,
            fontSize: isTotal ? 20 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
