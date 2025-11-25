import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'library_screen.dart';
import 'bottom_nav_screen.dart'; // for BasketScreen

class MyTabBar extends StatefulWidget {
  static const String routeName = "/tabs";

  const MyTabBar({super.key});

  @override
  State<MyTabBar> createState() => _MyTabBarState();
}

class _MyTabBarState extends State<MyTabBar> with TickerProviderStateMixin {
  late TabController tabController;

  final List<Widget> pages = const [
    // HomeScreen is not const because it has data list,
    // if you want const, adapt it
    // HomeScreen(),
    LibraryScreen(),
    BasketScreen(),
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> allPages = [
      HomeScreen(),
      const LibraryScreen(),
      const BasketScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 33, 107, 235),
        title: const Text(
          "Store INSAT",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: tabController,
          labelColor: Colors.white,
          tabs: const [
            Tab(icon: Icon(Icons.home_outlined), text: "Home"),
            Tab(icon: Icon(Icons.bookmark_outline), text: "Library"),
            Tab(icon: Icon(Icons.shopping_bag), text: "Basket"),
          ],
        ),
      ),
      body: TabBarView(controller: tabController, children: allPages),
    );
  }
}
