import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/booking_provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_container.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';

class BookingHistoryScreen extends ConsumerWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(bookingsProvider);
    final padding = Responsive.padding(context);
    final dateFormat = DateFormat('MMM dd, yyyy');

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(padding),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: GlassContainer(
                        padding: EdgeInsets.all(Responsive.spacing(context, multiplier: 1.2)),
                        borderRadius: Responsive.borderRadius(context),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: Responsive.iconSize(context, base: 20),
                        ),
                      ),
                    ),
                    SizedBox(width: Responsive.spacing(context, multiplier: 1.5)),
                    Expanded(
                      child: Text(
                        'Booking History',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: Responsive.fontSize(context, 22),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    GlassContainer(
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.spacing(context, multiplier: 1.5),
                        vertical: Responsive.spacing(context),
                      ),
                      borderRadius: Responsive.borderRadius(context),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.bookmark_rounded,
                            color: AppColors.primary,
                            size: Responsive.iconSize(context, base: 18),
                          ),
                          SizedBox(width: Responsive.spacing(context, multiplier: 0.5)),
                          Text(
                            '${bookings.length}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: Responsive.fontSize(context, 14),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Bookings List
              Expanded(
                child: bookings.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.history_rounded,
                              size: 80,
                              color: Colors.white.withValues(alpha: 0.2),
                            ),
                            SizedBox(height: Responsive.spacing(context, multiplier: 2)),
                            Text(
                              'No Bookings Yet',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: Responsive.fontSize(context, 20),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context)),
                            Text(
                              'Your booking history will appear here',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.6),
                                fontSize: Responsive.fontSize(context, 14),
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, multiplier: 3)),
                            GestureDetector(
                              onTap: () => Navigator.of(context).pop(),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: Responsive.spacing(context, multiplier: 3),
                                  vertical: Responsive.spacing(context, multiplier: 1.5),
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: AppColors.primaryGradient,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    Responsive.borderRadius(context),
                                  ),
                                ),
                                child: Text(
                                  'Browse Cars',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: Responsive.fontSize(context, 14),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: padding),
                        itemCount: bookings.length,
                        itemBuilder: (context, index) {
                          final booking = bookings[bookings.length - 1 - index]; // Reverse order (newest first)
                          final days = booking.totalDays;

                          return Container(
                            margin: EdgeInsets.only(
                              bottom: Responsive.spacing(context, multiplier: 1.5),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                Responsive.borderRadius(context, base: 20),
                              ),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(
                                      Responsive.borderRadius(context, base: 20),
                                    ),
                                    border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.2),
                                      width: 1,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      // Car Image and Info
                                      Row(
                                        children: [
                                          // Car Image
                                          ClipRRect(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(
                                                Responsive.borderRadius(context, base: 20),
                                              ),
                                            ),
                                            child: Image.network(
                                              booking.car.imageUrl,
                                              width: 120,
                                              height: 100,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  width: 120,
                                                  height: 100,
                                                  color: Colors.grey.withValues(alpha: 0.3),
                                                  child: const Icon(
                                                    Icons.directions_car,
                                                    color: Colors.white54,
                                                    size: 40,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          // Car Details
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.all(
                                                Responsive.spacing(context, multiplier: 1.5),
                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          '${booking.car.brand} ${booking.car.name}',
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: Responsive.fontSize(context, 16),
                                                            fontWeight: FontWeight.bold,
                                                          ),
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Container(
                                                        padding: EdgeInsets.symmetric(
                                                          horizontal: Responsive.spacing(context),
                                                          vertical: Responsive.spacing(context, multiplier: 0.3),
                                                        ),
                                                        decoration: BoxDecoration(
                                                          color: _getStatusColor(booking.pickupDate, booking.dropoffDate),
                                                          borderRadius: BorderRadius.circular(10),
                                                        ),
                                                        child: Text(
                                                          _getStatusText(booking.pickupDate, booking.dropoffDate),
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: Responsive.fontSize(context, 10),
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: Responsive.spacing(context, multiplier: 0.5)),
                                                  Text(
                                                    'Booking ID: ${booking.id.substring(0, 8).toUpperCase()}',
                                                    style: TextStyle(
                                                      color: Colors.white.withValues(alpha: 0.6),
                                                      fontSize: Responsive.fontSize(context, 11),
                                                    ),
                                                  ),
                                                  SizedBox(height: Responsive.spacing(context)),
                                                  Row(
                                                    children: [
                                                      Icon(
                                                        Icons.calendar_today_rounded,
                                                        color: AppColors.primary,
                                                        size: 14,
                                                      ),
                                                      SizedBox(width: Responsive.spacing(context, multiplier: 0.5)),
                                                      Text(
                                                        '$days ${days == 1 ? 'day' : 'days'}',
                                                        style: TextStyle(
                                                          color: Colors.white.withValues(alpha: 0.8),
                                                          fontSize: Responsive.fontSize(context, 12),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      // Divider
                                      Container(
                                        height: 1,
                                        color: Colors.white.withValues(alpha: 0.1),
                                      ),
                                      // Booking Details
                                      Padding(
                                        padding: EdgeInsets.all(
                                          Responsive.spacing(context, multiplier: 1.5),
                                        ),
                                        child: Column(
                                          children: [
                                            // Dates Row
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: _buildDetailItem(
                                                    context: context,
                                                    icon: Icons.play_arrow_rounded,
                                                    label: 'Pickup',
                                                    value: dateFormat.format(booking.pickupDate),
                                                    iconColor: AppColors.success,
                                                  ),
                                                ),
                                                Container(
                                                  height: 30,
                                                  width: 1,
                                                  color: Colors.white.withValues(alpha: 0.1),
                                                ),
                                                Expanded(
                                                  child: _buildDetailItem(
                                                    context: context,
                                                    icon: Icons.stop_rounded,
                                                    label: 'Drop-off',
                                                    value: dateFormat.format(booking.dropoffDate),
                                                    iconColor: AppColors.error,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: Responsive.spacing(context, multiplier: 1.5)),
                                            // Locations Row
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: _buildDetailItem(
                                                    context: context,
                                                    icon: Icons.location_on_outlined,
                                                    label: 'From',
                                                    value: booking.pickupLocation,
                                                    iconColor: Colors.amber,
                                                  ),
                                                ),
                                                Container(
                                                  height: 30,
                                                  width: 1,
                                                  color: Colors.white.withValues(alpha: 0.1),
                                                ),
                                                Expanded(
                                                  child: _buildDetailItem(
                                                    context: context,
                                                    icon: Icons.location_on,
                                                    label: 'To',
                                                    value: booking.dropoffLocation,
                                                    iconColor: Colors.amber,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: Responsive.spacing(context, multiplier: 1.5)),
                                            // Price Row
                                            Container(
                                              padding: EdgeInsets.all(
                                                Responsive.spacing(context, multiplier: 1.2),
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.primary.withValues(alpha: 0.15),
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    'Total Amount',
                                                    style: TextStyle(
                                                      color: Colors.white.withValues(alpha: 0.8),
                                                      fontSize: Responsive.fontSize(context, 14),
                                                    ),
                                                  ),
                                                  Text(
                                                    '\$${booking.totalPrice.toStringAsFixed(2)}',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: Responsive.fontSize(context, 18),
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 16,
          ),
          SizedBox(width: Responsive.spacing(context, multiplier: 0.5)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: Responsive.fontSize(context, 10),
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: Responsive.fontSize(context, 12),
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(DateTime pickupDate, DateTime dropoffDate) {
    final now = DateTime.now();
    if (now.isBefore(pickupDate)) {
      return AppColors.primary; // Upcoming
    } else if (now.isAfter(dropoffDate)) {
      return Colors.grey; // Completed
    } else {
      return AppColors.success; // Active
    }
  }

  String _getStatusText(DateTime pickupDate, DateTime dropoffDate) {
    final now = DateTime.now();
    if (now.isBefore(pickupDate)) {
      return 'Upcoming';
    } else if (now.isAfter(dropoffDate)) {
      return 'Completed';
    } else {
      return 'Active';
    }
  }
}
