import 'package:flutter/material.dart';
import '../models/book.dart';

class DetailsScreen extends StatefulWidget {
  final Book book;

  const DetailsScreen({super.key, required this.book});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  // quantity of this book in stock
  int quantity = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.book.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. Image
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                widget.book.image,
                width: 250,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 2. Short title and available quantity
          Center(
            child: Text(
              'Available: $quantity',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),

          const SizedBox(height: 16),

          // 3. Description
          const Text(
            'Lorem ipsum dolor sit amet consectetur adipiscing elit. Sed non risus. '
            'Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. '
            'Cras elementum ultrices diam. Maecenas ligula massa, varius a, semper congue.',
            textAlign: TextAlign.justify,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          // 4. Price
          Center(
            child: Text(
              '${widget.book.price} TND',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 16),

          // 5. Purchase button
          Center(
            child: ElevatedButton.icon(
              onPressed: quantity > 0
                  ? () {
                      setState(() {
                        quantity--;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Purchased 1 copy. Remaining: $quantity',
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    }
                  : null,
              icon: const Icon(Icons.shopping_bag),
              label: const Text(
                'Purchase',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
