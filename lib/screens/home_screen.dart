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
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
  }

  Future<void> _showBook(Book book) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || done != true) return;
    setState(() => book.finished = true);
  }

  Widget _bookRow(Book book) {
    return InkWell(
      onTap: () => _showBook(book),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                  fontSize: book.title.length >= 60 ? 13 : 14,
                  decoration: book.finished ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              book.finished ? Icons.check_circle : Icons.menu_book,
              semanticLabel: book.finished ? 'อ่านจบแล้ว' : 'ยังอ่านไม่จบ',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final finished = _books.where((book) => book.finished).length;
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: SafeArea(
        child: Column(
          children: [
            Text('อ่านจบ $finished/${_books.length} เล่ม'),
            const SizedBox(height: 8),
            Expanded(
              child: _books.isEmpty
                  ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: _books.length,
                      itemBuilder: (_, index) => _bookRow(_books[index]),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        tooltip: 'เพิ่มหนังสือ',
        child: const Icon(Icons.add),
      ),
    );
  }
}
