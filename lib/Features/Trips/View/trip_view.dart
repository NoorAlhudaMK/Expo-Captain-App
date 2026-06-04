import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Core/Colors/app_colors.dart';
import '../../../Core/Radius/AppRadius.dart';
import '../BLoC/trip_bloc.dart';
import '../BLoC/trip_state.dart';

class TripHistoryView extends StatelessWidget {
  const TripHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      body: SafeArea(
        child: BlocBuilder<TripBloc, TripState>(
          builder: (context, state) {
            return ListView(
              padding: const EdgeInsets.all(AppSizes.paddingMd),
              children: [
                _buildHeader(state.totalEarnings),
                const SizedBox(height: 16),
                _buildSection("اليوم", state.todayTrips),
                _buildSection("أمس", state.yesterdayTrips),
                _buildSection("3 أيام", state.olderTrips),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(double total) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("سجل الرحلات", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold,  )),
      Text("إجمالي الأرباح: $total د.ع", style: TextStyle(color: AppColors().primary, fontWeight: FontWeight.bold,  )),
    ],
  );

  Widget _buildSection(String title, List<Map<String, dynamic>> trips) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold,  )),
            Text("${trips.length} رحلات", style: TextStyle(color: AppColors().textSecondary, fontSize: 12)),
          ],
        ),
      ),
      ...trips.map((trip) => _buildTripCard(trip)).toList(),
    ],
  );

  Widget _buildTripCard(Map<String, dynamic> trip) {
    final colors = AppColors();
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingSm),
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      decoration: BoxDecoration(
        color: colors.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        border: Border.all(color: colors.cardBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(trip['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold,  )),
              const Spacer(),
              Text("${trip['amount']} د.ع", style: TextStyle(color: colors.primary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(trip['id'], style: TextStyle(color: colors.textSecondary, fontSize: 12)),
              const Spacer(),
              _buildStarRating(trip['rating']),
            ],
          ),
          const Divider(color: Colors.white10),
          Row(
            children: [
              _buildInfoItem(Icons.access_time, trip['duration']),
              const SizedBox(width: 16),
              _buildInfoItem(Icons.home_work_outlined, "${trip['stops']} محطات"),
              const SizedBox(width: 16),
              _buildInfoItem(Icons.location_on_outlined, trip['location']),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text) => Row(
    children: [
      Icon(icon, size: 14, color: AppColors().textSecondary),
      const SizedBox(width: 4),
      Text(text, style: TextStyle(color: AppColors().textSecondary, fontSize: 12)),
    ],
  );

  Widget _buildStarRating(int count) => Row(
    children: List.generate(5, (index) => Icon(Icons.star, size: 14,
        color: index < count ? Colors.amber : Colors.white10)),
  );
}