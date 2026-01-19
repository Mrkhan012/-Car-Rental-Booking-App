import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/car_model.dart';
import '../providers/car_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/booking_provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/car_card.dart';
import '../widgets/glass_container.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import 'car_detail_screen.dart';
import 'login_screen.dart';
import 'booking_history_screen.dart';

// Search query provider
final searchQueryProvider = StateProvider<String>((ref) => '');

// Filtered cars provider
final filteredCarsProvider = Provider<List<Car>>((ref) {
  final cars = ref.watch(carsProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();

  if (query.isEmpty) return cars;

  return cars.where((car) {
    return car.name.toLowerCase().contains(query) ||
        car.brand.toLowerCase().contains(query) ||
        car.transmission.toLowerCase().contains(query) ||
        car.fuelType.toLowerCase().contains(query);
  }).toList();
});

class CarListScreen extends ConsumerStatefulWidget {
  const CarListScreen({super.key});

  @override
  ConsumerState<CarListScreen> createState() => _CarListScreenState();
}

class _CarListScreenState extends ConsumerState<CarListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cars = ref.watch(filteredCarsProvider);
    final allCars = ref.watch(carsProvider);
    final user = ref.watch(authProvider);
    final bookings = ref.watch(bookingsProvider);
    final padding = Responsive.padding(context);
    final isTablet = Responsive.isTablet(context);
    final isDesktop = Responsive.isDesktop(context);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(padding),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hello, ${user?.name ?? 'Guest'}',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.7),
                                  fontSize: Responsive.fontSize(context, 14),
                                ),
                              ),
                              SizedBox(height: Responsive.spacing(context, multiplier: 0.5)),
                              Text(
                                'Find Your Dream Car',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: Responsive.fontSize(context, 24),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Booking History Button
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const BookingHistoryScreen(),
                              ),
                            );
                          },
                          child: Stack(
                            children: [
                              GlassContainer(
                                padding: EdgeInsets.all(Responsive.spacing(context, multiplier: 1.2)),
                                borderRadius: Responsive.borderRadius(context),
                                child: Icon(
                                  Icons.history_rounded,
                                  color: Colors.white,
                                  size: Responsive.iconSize(context, base: 22),
                                ),
                              ),
                              if (bookings.isNotEmpty)
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      '${bookings.length}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(width: Responsive.spacing(context)),
                        // Logout Button
                        GestureDetector(
                          onTap: () async {
                            await ref.read(authProvider.notifier).logout();
                            if (context.mounted) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => const LoginScreen(),
                                ),
                              );
                            }
                          },
                          child: GlassContainer(
                            padding: EdgeInsets.all(Responsive.spacing(context, multiplier: 1.2)),
                            borderRadius: Responsive.borderRadius(context),
                            child: Icon(
                              Icons.logout_rounded,
                              color: Colors.white,
                              size: Responsive.iconSize(context, base: 22),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Responsive.spacing(context, multiplier: 2)),
                    // Search Bar - Fixed styling
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          Responsive.borderRadius(context),
                        ),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.15),
                          width: 1,
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.spacing(context, multiplier: 1.5),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search_rounded,
                            color: Colors.white.withValues(alpha: 0.6),
                            size: Responsive.iconSize(context),
                          ),
                          SizedBox(width: Responsive.spacing(context)),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (value) {
                                ref.read(searchQueryProvider.notifier).state = value;
                              },
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: Responsive.fontSize(context, 14),
                              ),
                              decoration: InputDecoration(
                                hintText: 'Search by name, brand, fuel...',
                                hintStyle: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  fontSize: Responsive.fontSize(context, 14),
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: Responsive.spacing(context, multiplier: 1.5),
                                ),
                              ),
                            ),
                          ),
                          if (searchQuery.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                _searchController.clear();
                                ref.read(searchQueryProvider.notifier).state = '';
                              },
                              child: Icon(
                                Icons.close_rounded,
                                color: Colors.white.withValues(alpha: 0.6),
                                size: Responsive.iconSize(context, base: 20),
                              ),
                            ),
                          if (searchQuery.isEmpty)
                            Container(
                              padding: EdgeInsets.all(Responsive.spacing(context)),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(
                                  Responsive.borderRadius(context, base: 10),
                                ),
                              ),
                              child: Icon(
                                Icons.tune_rounded,
                                color: Colors.white,
                                size: Responsive.iconSize(context, base: 20),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Stats Row
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Row(
                  children: [
                    _buildStatCard(
                      context: context,
                      icon: Icons.directions_car_rounded,
                      value: '${allCars.length}',
                      label: 'Total Cars',
                      color: AppColors.primary,
                    ),
                    SizedBox(width: Responsive.spacing(context, multiplier: 1.2)),
                    _buildStatCard(
                      context: context,
                      icon: Icons.check_circle_outline,
                      value: '${allCars.where((c) => c.isAvailable).length}',
                      label: 'Available',
                      color: AppColors.success,
                    ),
                    SizedBox(width: Responsive.spacing(context, multiplier: 1.2)),
                    _buildStatCard(
                      context: context,
                      icon: Icons.bookmark_rounded,
                      value: '${bookings.length}',
                      label: 'Bookings',
                      color: Colors.amber,
                    ),
                  ],
                ),
              ),
              SizedBox(height: Responsive.spacing(context, multiplier: 2)),
              // Section Title with search results
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      searchQuery.isEmpty
                          ? 'Available Cars'
                          : 'Search Results (${cars.length})',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: Responsive.fontSize(context, 18),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (searchQuery.isNotEmpty)
                      TextButton(
                        onPressed: () {
                          _searchController.clear();
                          ref.read(searchQueryProvider.notifier).state = '';
                        },
                        child: Text(
                          'Clear',
                          style: TextStyle(
                            color: AppColors.primary.withValues(alpha: 0.9),
                            fontSize: Responsive.fontSize(context, 14),
                          ),
                        ),
                      ),
                    if (searchQuery.isEmpty)
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'View All',
                          style: TextStyle(
                            color: AppColors.primary.withValues(alpha: 0.9),
                            fontSize: Responsive.fontSize(context, 14),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Car List - Grid for tablet/desktop, List for mobile
              Expanded(
                child: cars.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 60,
                              color: Colors.white.withValues(alpha: 0.3),
                            ),
                            SizedBox(height: Responsive.spacing(context, multiplier: 2)),
                            Text(
                              'No cars found',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.7),
                                fontSize: Responsive.fontSize(context, 16),
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context)),
                            Text(
                              'Try a different search term',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.5),
                                fontSize: Responsive.fontSize(context, 14),
                              ),
                            ),
                          ],
                        ),
                      )
                    : isTablet || isDesktop
                        ? GridView.builder(
                            padding: EdgeInsets.symmetric(horizontal: padding),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: isDesktop ? 3 : 2,
                              childAspectRatio: 0.75,
                              crossAxisSpacing: Responsive.spacing(context, multiplier: 1.5),
                              mainAxisSpacing: Responsive.spacing(context, multiplier: 1.5),
                            ),
                            itemCount: cars.length,
                            itemBuilder: (context, index) {
                              final car = cars[index];
                              return CarCard(
                                car: car,
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => CarDetailScreen(car: car),
                                    ),
                                  );
                                },
                              );
                            },
                          )
                        : ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: padding),
                            itemCount: cars.length,
                            itemBuilder: (context, index) {
                              final car = cars[index];
                              return CarCard(
                                car: car,
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => CarDetailScreen(car: car),
                                    ),
                                  );
                                },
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

  Widget _buildStatCard({
    required BuildContext context,
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: GlassContainer(
        padding: EdgeInsets.symmetric(
          vertical: Responsive.spacing(context, multiplier: 1.5),
          horizontal: Responsive.spacing(context),
        ),
        borderRadius: Responsive.borderRadius(context),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: Responsive.iconSize(context),
            ),
            SizedBox(height: Responsive.spacing(context)),
            Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: Responsive.fontSize(context, 18),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.spacing(context, multiplier: 0.5)),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: Responsive.fontSize(context, 11),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
