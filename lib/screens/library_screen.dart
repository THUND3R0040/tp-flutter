import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/library_cell.dart';
import '../data/books_data.dart'; // <-- shared books
import 'details_screen.dart';

class LibraryScreen extends StatelessWidget {
  static const String routeName = "/library";

  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // use the same global `books` list
    return Scaffold(
      appBar: AppBar(title: const Text('Library')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemCount: books.length,
          itemBuilder: (context, index) {
            final Book book = books[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailsScreen(book: book)),
                );
              },
              child: LibraryCell(book),
            );
          },
        ),
      ),
    );
  }
}
