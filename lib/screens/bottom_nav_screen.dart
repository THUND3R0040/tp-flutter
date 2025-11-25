import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'library_screen.dart';
import '../widgets/custom_drawer.dart';
import 'my_tab_bar.dart';

class BasketScreen extends StatelessWidget {
  static const String routeName = "/basket";

  const BasketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Basket screen",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

class BottomNavScreen extends StatefulWidget {
  static const String routeName = "/bottom-nav";

  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int mCurrentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    LibraryScreen(),
    BasketScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 33, 107, 235),
        title: const Text(
          'Store INSAT',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      drawer: CustomDrawer(
        "Go to TabBar",
        const Icon(Icons.tab),
        () {
          Navigator.pop(context); // close drawer
          Navigator.pushNamed(context, MyTabBar.routeName);
        },
      ),

      body: pages[mCurrentIndex],

      // show the grid FAB only on the Home tab
      floatingActionButton: mCurrentIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LibraryScreen(),
                  ),
                );
              },
              child: const Icon(Icons.grid_view),
            )
          : null,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: mCurrentIndex,
        onTap: (value) {
          setState(() {
            mCurrentIndex = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_outline),
            label: "Library",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_basket),
            label: "Basket",
          ),
        ],
      ),
    );
  }
}
