import 'package:flutter/material.dart';
import 'book_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Библиотека',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const BookListScreen(),
    );
  }
}

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final List<Map<String, dynamic>> books = [
    {
      'id': '001',
      'name': 'Война и мир',
      'description': 'Роман-эпопея о жизни русского общества в эпоху войн против Наполеона.',
      'author': 'Лев Толстой',
      'year': 1869,
      'isAvailable': true,
      'imageAsset': 'assets/images/war_and_peace.jpg',
    },
    {
      'id': '002',
      'name': 'Мастер и Маргарита',
      'description': 'Мистический роман о дьяволе, посетившем советскую Москву.',
      'author': 'Михаил Булгаков',
      'year': 1967,
      'isAvailable': false,
      'imageAsset': 'assets/images/master_and_margarita.jpg',
    },
    {
      'id': '003',
      'name': 'Преступление и наказание',
      'description': 'Психологический роман о студенте Раскольникове и его теории о сверхчеловеке.',
      'author': 'Фёдор Достоевский',
      'year': 1866,
      'isAvailable': true,
      'imageAsset': 'assets/images/crime_and_punishment.jpg',
    },
    {
      'id': '004',
      'name': '1984',
      'description': 'Антиутопия о тоталитарном обществе, где правят ложь и слежка.',
      'author': 'Джордж Оруэлл',
      'year': 1949,
      'isAvailable': true,
      'imageAsset': 'assets/images/1984.jpg',
    },
    {
      'id': '005',
      'name': 'Маленький принц',
      'description': 'Философская сказка о дружбе, любви и одиночестве.',
      'author': 'Антуан де Сент-Экзюпери',
      'year': 1943,
      'isAvailable': false,
      'imageAsset': 'assets/images/little_prince.jpg',
    },
    {
      'id': '006',
      'name': 'Евгений Онегин',
      'description': 'Роман в стихах о судьбе русского дворянина и трагической любви.',
      'author': 'Александр Пушкин',
      'year': 1833,
      'isAvailable': true,
      'imageAsset': 'assets/images/onegin.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Моя библиотека'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return BookCard(
            name: book['name'],
            author: book['author'],
            description: book['description'],
            year: book['year'],
            isAvailable: book['isAvailable'],
            imageAsset: book['imageAsset'],
          );
        },
      ),
    );
  }
}