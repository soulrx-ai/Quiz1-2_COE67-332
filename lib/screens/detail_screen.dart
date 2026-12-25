import 'package:flutter/material.dart';

import '../models/book.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('${book.pages} หน้า'),
          const SizedBox(height: 8),
          Text(book.finished ? 'อ่านจบแล้ว' : 'ยังอ่านไม่จบ'),
          const SizedBox(height: 24),
          if (!book.finished)
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('อ่านจบแล้ว'),
            ),
        ],
      ),
    );
  }
}
