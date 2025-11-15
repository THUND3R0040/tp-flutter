import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/home_cell.dart';
import 'library_screen.dart';
import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Book> books = [
    Book("L'ombre du vent", 40, 'ombreduvent.jpg'),
    Book('La Prof McFADDEN', 50, 'second.jpg'),
    Book('Another Book', 35, 'ombreduvent.jpg'),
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
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailsScreen(book: book)),
              );
            },
            child: HomeCell(book),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => LibraryScreen(books: books)),
          );
        },
        child: const Icon(Icons.grid_view),
      ),
    );
  }
}
