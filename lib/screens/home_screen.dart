import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/home_cell.dart';
import '../data/books_data.dart';
import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "/home";

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: books.length,
      itemBuilder: (context, index) {
        final Book book = books[index];
        return InkWell(
          onTap: () {
            // named route 
            Navigator.pushNamed(
              context,
              DetailsScreen.routeName,
              arguments: book,
            );
          },
          child: HomeCell(book),
        );
      },
    );
  }
}
