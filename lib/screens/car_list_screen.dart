import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/car_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/car_card.dart';
import '../widgets/glass_container.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import 'car_detail_screen.dart';
import 'login_screen.dart';

class CarListScreen extends ConsumerWidget {
  const CarListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cars = ref.watch(carsProvider);
    final user = ref.watch(authProvider);
    final padding = Responsive.padding(context);
    final isTablet = Responsive.isTablet(context);
    final isDesktop = Responsive.isDesktop(context);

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
                    // Search Bar
                    GlassContainer(
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.spacing(context, multiplier: 1.5),
                        vertical: Responsive.spacing(context, multiplier: 0.5),
                      ),
                      borderRadius: Responsive.borderRadius(context),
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
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: Responsive.fontSize(context, 14),
                              ),
                              decoration: InputDecoration(
                                hintText: 'Search cars...',
                                hintStyle: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  fontSize: Responsive.fontSize(context, 14),
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: Responsive.spacing(context, multiplier: 1.2),
                                ),
                              ),
                            ),
                          ),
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
                      value: '${cars.length}',
                      label: 'Total Cars',
                      color: AppColors.primary,
                    ),
                    SizedBox(width: Responsive.spacing(context, multiplier: 1.2)),
                    _buildStatCard(
                      context: context,
                      icon: Icons.check_circle_outline,
                      value: '${cars.where((c) => c.isAvailable).length}',
                      label: 'Available',
                      color: AppColors.success,
                    ),
                    SizedBox(width: Responsive.spacing(context, multiplier: 1.2)),
                    _buildStatCard(
                      context: context,
                      icon: Icons.star_rounded,
                      value: '4.8',
                      label: 'Rating',
                      color: Colors.amber,
                    ),
                  ],
                ),
              ),
              SizedBox(height: Responsive.spacing(context, multiplier: 2)),
              // Section Title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Available Cars',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: Responsive.fontSize(context, 18),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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
                child: isTablet || isDesktop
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
