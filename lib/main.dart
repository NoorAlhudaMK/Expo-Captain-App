import 'package:expo_captain_app/Features/Account/BLoC/account_bloc.dart';
import 'package:expo_captain_app/Features/Auth/View/login_view.dart';
import 'package:expo_captain_app/Features/Wallet/BLoC/wallet_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'Core/Colors/app_colors.dart';
import 'Features/Auth/BLoC/auth_bloc.dart';
import 'Features/MainPage/BLoC/home_bloc.dart';
import 'Features/Radar/BLoC/radar_bloc.dart';
import 'Features/Trips/BLoC/trip_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(create: (context) => HomeBloc()),
        BlocProvider<AuthBloc>(create: (context) => AuthBloc()),
        BlocProvider<RadarBloc>(create: (context) => RadarBloc()),
        BlocProvider<WalletBloc>(create: (context) => WalletBloc()),
        BlocProvider<TripBloc>(create: (context) => TripBloc()),
        BlocProvider<AccountBloc>(create: (context) => AccountBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Expo App',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Tajawal',
          primaryColor: AppColors().primary,
          textTheme: TextTheme(
            bodyLarge: TextStyle(color: AppColors().textMain),
            bodyMedium: TextStyle(color: AppColors().textMain),
            titleLarge: TextStyle(color: AppColors().textMain, fontWeight: FontWeight.bold),
          ),
        ),
        home: LoginView(),
      ),
    );
  }
}
