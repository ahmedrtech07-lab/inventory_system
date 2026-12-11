import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/des.dart';
import 'package:inventory_system/modules/LodingsScreen.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/Network/Local/shared_Prefernces.dart'
    show CashHelper;
import 'package:inventory_system/shared/compoments/list.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CashHelper.init();

  final bool isDark = CashHelper.getBoolean(key: 'isDark') ?? false;


  runApp(
    BlocProvider<AppCubit>(
      create: (context) => AppCubit()
        ..changeAppMode(fromShared: isDark)
        ..startSplashTimer()
        ..createDataBase(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const brandSeed = Color(0xFF2563EB);

    return BlocBuilder<AppCubit, AppStates>(
      builder: (BuildContext context, AppStates state) {
        final cubit = AppCubit.get(context);

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: cubit.isDark ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: brandSeed,
              brightness: Brightness.light,
              surface: const Color(0xFFF8FAFC),
            ),
            scaffoldBackgroundColor: const Color(0xFFF8FAFC),
            cardColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.black),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              elevation: 20.0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: brandSeed,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: true,
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: brandSeed,
              brightness: Brightness.dark,
              surface: Colors.black,
            ),
            scaffoldBackgroundColor: Colors.black,
            appBarTheme: const AppBarTheme(
              titleSpacing: 20.0,
              elevation: 0.0,
              titleTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
              iconTheme: IconThemeData(color: Colors.white),
            ),

            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              type: BottomNavigationBarType.fixed,
              selectedItemColor: brandSeed,
              unselectedItemColor: Colors.grey,
              elevation: 20.0,
              showUnselectedLabels: true,
            ),
          ),
          home: Lodingsscreen(),
        );
      },
    );
  }
}