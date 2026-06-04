import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import '../../../Core/Colors/app_colors.dart';
import '../../Account/View/account_view.dart';
import '../../Radar/View/radar_view.dart';
import '../../Trips/View/trip_view.dart';
import '../../Wallet/View/wallet_view.dart';
import '../BLoC/home_bloc.dart';
import '../BLoC/home_event.dart';
import '../BLoC/home_state.dart';


class MainHomePage extends StatelessWidget {
  MainHomePage({super.key});

  final List<Widget> _pages = [
    RadarView(),
    WalletView(),
    TripHistoryView(),
    AccountView(),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();

    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, homeState) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: colors.scaffoldBackground,
            body: SafeArea(
              child: _pages[homeState.currentIndex],
            ),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0D1527),
                border: Border(
                  top: BorderSide(
                    color: Colors.white.withOpacity(0.05),
                    width: 1,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: SalomonBottomBar(
                  currentIndex: homeState.currentIndex,
                  onTap: (index) {
                    context.read<HomeBloc>().add(ChangeTabEvent(index));
                  },
                  selectedItemColor: colors.primaryGreen,
                  unselectedItemColor: colors.textSecondary,
                  items: [
                    /// 1. الرادار (الرئيسية)
                    SalomonBottomBarItem(
                      icon: const Icon(Icons.sensors_rounded),
                      title: const Text("الرادار", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      selectedColor: colors.primaryGreen,
                    ),

                    /// 2. المحفظة
                    SalomonBottomBarItem(
                      icon: const Icon(Icons.account_balance_wallet_outlined),
                      title: const Text("المحفظة", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      selectedColor: colors.primaryGreen,
                    ),

                    /// 3. الرحلات
                    SalomonBottomBarItem(
                      icon: const Icon(Icons.explore_outlined),
                      title: const Text("الرحلات", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      selectedColor: colors.primaryGreen,
                    ),

                    /// 4. الحساب الشخصي
                    SalomonBottomBarItem(
                      icon: const Icon(Icons.person_outline_rounded),
                      title: const Text("حسابي", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      selectedColor: colors.primaryGreen,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}