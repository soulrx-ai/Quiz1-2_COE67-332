import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _books = <Book>[];

  Future<void> _addBook() async {
    final book = await Navigator.of(context)
        .push<Book>(MaterialPageRoute<Book>(builder: (_) => const AddScreen()));
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
  }

  Future<void> _openBook(Book book) async {
    final finished = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || finished != true) return;
    setState(() => book.finished = true);
  }

  @override
  Widget build(BuildContext context) {
    final finishedCount = _books.where((book) => book.finished).length;

    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        tooltip: 'เพิ่มหนังสือ',
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('อ่านจบ $finishedCount/${_books.length} เล่ม'),
            ),
            Expanded(
              child: _books.isEmpty
                  ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: _books.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final book = _books[index];
                        return InkWell(
                          onTap: () => _openBook(book),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(child: Text('${book.pages}')),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    book.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      decoration: book.finished
                                          ? TextDecoration.lineThrough
                                          : TextDecoration.none,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Icon(
                                  book.finished
                                      ? Icons.check_circle
                                      : Icons.radio_button_unchecked,
                                  semanticLabel: book.finished
                                      ? 'อ่านจบแล้ว'
                                      : 'ยังอ่านไม่จบ',
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
