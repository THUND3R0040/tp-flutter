import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/library_screen.dart';
import 'screens/details_screen.dart';
import 'screens/bottom_nav_screen.dart';
import 'screens/my_tab_bar.dart';
import 'screens/signup_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Store INSAT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 33, 107, 235),
        ),
        useMaterial3: true,
      ),
      // initialRoute: SignUpScreen.routeName, 
      //home: const BottomNavScreen(),
      initialRoute: SignUpScreen.routeName,
      routes: {
        BottomNavScreen.routeName: (context) => const BottomNavScreen(),
        MyTabBar.routeName: (context) => const MyTabBar(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        LibraryScreen.routeName: (context) => const LibraryScreen(),
        DetailsScreen.routeName: (context) => const DetailsScreen(),
        SignUpScreen.routeName: (context) => const SignUpScreen(),
      },
    );
  }
}
