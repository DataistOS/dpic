// lib/app.dart
import 'package:flutter/material.dart';
import 'features/book_reader/book_reader.dart';

class DpicApp extends StatelessWidget {
  const DpicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DPIC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const BookReaderPage(),
    );
  }
}
