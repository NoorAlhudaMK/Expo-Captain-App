import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Core/Colors/app_colors.dart';
import '../../../Core/Radius/AppRadius.dart';
import '../BLoC/account_bloc.dart';
import '../BLoC/account_state.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      appBar: AppBar(
        title: const Text("حسابي", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold,)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocBuilder<AccountBloc, AccountState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(AppSizes.paddingMd),
            children: [
              _buildProfileCard(colors, state),
              const SizedBox(height: 16),
              _buildStatsRow(colors, state),
              const SizedBox(height: 24),
              _buildSectionTitle("الحساب"),
              _buildMenuItem(Icons.person_outline, "الملف الشخصي", colors),
              _buildMenuItem(Icons.notifications_none, "الإشعارات", colors, trailing: "مفعل"),
              _buildMenuItem(Icons.language, "اللغة", colors, trailing: "العربية"),
              const SizedBox(height: 24),
              _buildSectionTitle("الدعم"),
              _buildMenuItem(Icons.help_outline, "مركز المساعدة", colors),
              _buildMenuItem(Icons.chat_bubble_outline, "تواصل معنا", colors),
              _buildMenuItem(Icons.assignment_outlined, "شروط الاستخدام", colors),
              const SizedBox(height: 32),
              const Center(
                child: Text("وياك للكباتن · الإصدار 1.0.0",
                    style: TextStyle(color: Colors.white24, fontSize: 12, fontFamily: 'Cairo')),
              ),
              const SizedBox(height: 16),
              _buildLogoutButton(colors),
              const SizedBox(height: 32),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProfileCard(AppColors colors, AccountState state) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: colors.cardBackground, borderRadius: BorderRadius.circular(AppSizes.radiusLg)),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(12)),
          child: const Text("أ", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 16),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(state.name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(state.vehicle, style: TextStyle(color: colors.textSecondary)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: colors.primary.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
            child: Text("كابتن نشط ★ ${state.rating}", style: TextStyle(color: colors.primary, fontSize: 12)),
          ),
        ]),
      ],
    ),
  );

  Widget _buildStatsRow(AppColors colors, AccountState state) => Row(
    children: [
      _buildStatItem("التقييم", "${state.rating}", Icons.star, Colors.amber),
      _buildStatItem("أرباح هذا الشهر", "${state.monthlyEarnings}", Icons.monetization_on, colors.primary),
      _buildStatItem("الرحلات", "${state.totalTrips}", Icons.explore, Colors.blue),
    ],
  );

  Widget _buildStatItem(String title, String value, IconData icon, Color color) => Expanded(
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(color: AppColors().cardBackground, borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
      child: Column(children: [
        Icon(icon, color: color, size: 20),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        Text(title, style: TextStyle(color: AppColors().textSecondary, fontSize: 10)),
      ]),
    ),
  );

  Widget _buildSectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 8.0, right: 8.0),
    child: Text(title, style: TextStyle(color: AppColors().textSecondary, fontWeight: FontWeight.bold)),
  );

  Widget _buildMenuItem(IconData icon, String title, AppColors colors, {String? trailing}) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(color: colors.cardBackground, borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
    child: ListTile(
      leading: Icon(icon, color: colors.textSecondary),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null) Text(trailing, style: TextStyle(color: colors.primary)),
          const Icon(Icons.chevron_right, color: Colors.white24),
        ],
      ),
    ),
  );

  Widget _buildLogoutButton(AppColors colors) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Color(0xFFE11D48)), // إطار أحمر
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusLg)),
      ),
      onPressed: () {
        // منطق تسجيل الخروج
      },
      child: const Text("تسجيل الخروج",
          style: TextStyle(color: Color(0xFFE11D48), fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
    ),
  );
}