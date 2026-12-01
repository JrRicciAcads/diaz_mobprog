import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:diaz_mobprog/constants.dart';
import 'package:diaz_mobprog/screens/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'FaceBOOK',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: fbPrimary),
            scaffoldBackgroundColor: const Color(0xFFF4F7FF),
          ),
          initialRoute: '/home',
          routes: {'/home': (context) => const HomeScreen()},
        );
      },
    );
  }
}
