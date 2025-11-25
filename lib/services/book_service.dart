import 'package:sqflite/sqflite.dart';
import '../models/book.dart';
import 'database_helper.dart';

class BookService {
  Future<void> addBookToBasket(Book book) async {
    final db = await DatabaseHelper.instance.database;

    // You can use rawInsert as in the TP
    await db.transaction((txn) async {
      await txn.rawInsert(
        "INSERT INTO book(name, price, image) VALUES(?, ?, ?)",
        [book.name, book.price, book.image],
      );
    });
  }

  Future<List<Book>> fetchBasketBooks() async {
    final db = await DatabaseHelper.instance.database;
    final List<Book> books = [];

    await db.transaction((txn) async {
      final List<Map<String, Object?>> rows =
          await txn.rawQuery("SELECT * FROM book");
      for (var element in rows) {
        books.add(
          Book(
            element["name"] as String,
            element["price"] as int,
            element["image"] as String,
          ),
        );
      }
    });

    return books;
  }
}
