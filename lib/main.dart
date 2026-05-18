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
      'title': 'Война и мир',
      'author': 'Лев Толстой',
      'description': 'Роман-эпопея о жизни русского общества в эпоху войн против Наполеона.',
      'year': 1869,
      'genre': 'Роман-эпопея',
      'isAvailable': true,
      'imageAsset': 'assets/images/war_and_peace.jpg',
      'additionalInfo': '4 тома. Впервые опубликован в 1869 году. Считается одним из величайших произведений мировой литературы.',
    },
    {
      'id': '002',
      'title': 'Мастер и Маргарита',
      'author': 'Михаил Булгаков',
      'description': 'Мистический роман о дьяволе, посетившем советскую Москву.',
      'year': 1967,
      'genre': 'Мистика',
      'isAvailable': false,
      'imageAsset': 'assets/images/master_and_margarita.jpg',
      'additionalInfo': 'Не издавался при жизни автора. Опубликован в 1967 году в журнале "Москва".',
    },
    {
      'id': '003',
      'title': 'Преступление и наказание',
      'author': 'Фёдор Достоевский',
      'description': 'Психологический роман о студенте Раскольникове и его теории о сверхчеловеке.',
      'year': 1866,
      'genre': 'Психологический роман',
      'isAvailable': true,
      'imageAsset': 'assets/images/crime_and_punishment.jpg',
      'additionalInfo': 'Впервые опубликован в журнале "Русский вестник" в 1866 году.',
    },
    {
      'id': '004',
      'title': '1984',
      'author': 'Джордж Оруэлл',
      'description': 'Антиутопия о тоталитарном обществе, где правят ложь и слежка.',
      'year': 1949,
      'genre': 'Антиутопия',
      'isAvailable': true,
      'imageAsset': 'assets/images/1984.jpg',
      'additionalInfo': 'Написан в 1948 году. Название получено перестановкой цифр последних двух цифр года написания.',
    },
    {
      'id': '005',
      'title': 'Маленький принц',
      'author': 'Антуан де Сент-Экзюпери',
      'description': 'Философская сказка о дружбе, любви и одиночестве.',
      'year': 1943,
      'genre': 'Сказка',
      'isAvailable': false,
      'imageAsset': 'assets/images/little_prince.jpg',
      'additionalInfo': 'Переведена более чем на 300 языков. Одна из самых переводимых книг в мире.',
    },
    {
      'id': '006',
      'title': 'Евгений Онегин',
      'author': 'Александр Пушкин',
      'description': 'Роман в стихах о судьбе русского дворянина и трагической любви.',
      'year': 1833,
      'genre': 'Роман в стихах',
      'isAvailable': true,
      'imageAsset': 'assets/images/onegin.jpg',
      'additionalInfo': 'Пушкин работал над романом более 7 лет. Написан особой строфой — "онегинской".',
    },
  ];

  String _getStatusText(bool isAvailable) {
    return isAvailable ? 'Доступна' : 'Выдана';
  }

  Color _getStatusColor(bool isAvailable) {
    return isAvailable ? Colors.green : Colors.red;
  }

  void _showBookDetails(int index) {
    final book = books[index];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.book, color: Colors.deepPurple),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                book['title'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Изображение книги
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[200],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    book['imageAsset'],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: Icon(
                          Icons.book,
                          size: 50,
                          color: Colors.grey[400],
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Статус книги
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _getStatusColor(book['isAvailable']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _getStatusColor(book['isAvailable']),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      book['isAvailable'] ? Icons.check_circle : Icons.block,
                      size: 16,
                      color: _getStatusColor(book['isAvailable']),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _getStatusText(book['isAvailable']),
                      style: TextStyle(
                        color: _getStatusColor(book['isAvailable']),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Автор
              Text(
                '✍️ Автор: ${book['author']}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 12),

              // Жанр
              Text(
                '📚 Жанр: ${book['genre']}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 12),

              // Год издания
              Text(
                '📅 Год издания: ${book['year']}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 12),

              // Описание
              const Text(
                '📖 Описание:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(book['description']),

              const SizedBox(height: 12),

              // Дополнительная информация
              const Text(
                'ℹ️ Дополнительная информация:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(book['additionalInfo']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }

  void _showFavoriteSnackbar(String bookTitle, bool isAddedToFavorites) {
    final message = isAddedToFavorites
        ? '✅ Книга "$bookTitle" добавлена в избранное'
        : '❌ Книга "$bookTitle" удалена из избранного';

    final backgroundColor = isAddedToFavorites ? Colors.green : Colors.grey[700];

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        backgroundColor: backgroundColor,
      ),
    );
  }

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
            title: book['title'],
            author: book['author'],
            description: book['description'],
            year: book['year'],
            genre: book['genre'],
            isAvailable: book['isAvailable'],
            imageAsset: book['imageAsset'],
            statusText: _getStatusText(book['isAvailable']),
            statusColor: _getStatusColor(book['isAvailable']),
            onTap: () => _showBookDetails(index),
            onLikeChanged: (isLiked) => _showFavoriteSnackbar(book['title'], isLiked),
          );
        },
      ),
    );
  }
}