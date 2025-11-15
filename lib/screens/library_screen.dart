import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/library_cell.dart';
import 'details_screen.dart';

class LibraryScreen extends StatelessWidget {
  final List<Book> books;

  const LibraryScreen({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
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
            final book = books[index];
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
