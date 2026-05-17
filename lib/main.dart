import 'dart:async';

// 1. Enum (статусы книг)
enum BookStatus {
  available('Доступна'),
  borrowed('Выдана'),
  repair('На ремонте');

  const BookStatus(this.description);
  final String description;
}

// 2. Extension – добавляем эмодзи для статуса
extension BookStatusExtension on BookStatus {
  String get emoji {
    switch (this) {
      case BookStatus.available:
        return '📖';
      case BookStatus.borrowed:
        return '🔁';
      case BookStatus.repair:
        return '🛠️';
    }
  }
}

// 3. Класс с полями, методами и Generics (дополнительное поле типа T)
class Book<T> {
  final String id;
  final String title;
  final String author;
  final int year;
  BookStatus status;
  T? extraInfo; // generic: может быть String, Map, int и т.д.

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.year,
    this.status = BookStatus.available,
    this.extraInfo,
  });

  // Метод для печати информации о книге
  void printInfo() {
    print('${status.emoji} "$title" – ${author} (${year})');
    print('   Статус: ${status.description} (ID: $id)');
    if (extraInfo != null) {
      print('   Доп. информация: $extraInfo');
    }
    print('---');
  }

  // Асинхронный метод с Future – имитация изменения статуса
  Future<void> changeStatus(BookStatus newStatus) async {
    print('Меняем статус книги "$title" на "${newStatus.description}"...');
    await Future.delayed(Duration(seconds: 2)); // имитация долгой операции
    status = newStatus;
    print('✅ Статус обновлён: ${status.emoji} ${status.description}');
  }
}

// 4. Главная функция
void main() async {
  print('===== БИБЛИОТЕЧНЫЙ УЧЁТ =====\n');

  // 5. Generic-список (List<Book<dynamic>>)
  List<Book<dynamic>> library = [
    Book<String>(
      id: 'B001',
      title: 'Война и мир',
      author: 'Л. Толстой',
      year: 1869,
      extraInfo: '4 тома, издательство "Наука"',
    ),
    Book<Map<String, dynamic>>(
      id: 'B002',
      title: 'Мёртвые души',
      author: 'Н. Гоголь',
      year: 1842,
      status: BookStatus.borrowed,
      extraInfo: {'читатель': 'Петров И.', 'дата_выдачи': '10.05.2026'},
    ),
    Book<int>(
      id: 'B003',
      title: 'Преступление и наказание',
      author: 'Ф. Достоевский',
      year: 1866,
      status: BookStatus.repair,
      extraInfo: 3, // количество страниц, требующих реставрации (всего 10)
    ),
  ];

  // 6. Loops: for и forEach
  print('Список всех книг:');
  for (int i = 0; i < library.length; i++) {
    library[i].printInfo();
  }

  // 7. Anonymous function внутри forEach
  print('Книги, недоступные для выдачи:');
  library.forEach((book) {
    if (book.status != BookStatus.available) {
      print('⚠️ ${book.title} – ${book.status.description}');
    }
  });

  // 8. Future: массовое обновление статусов (книги на ремонте -> доступны)
  print('\n===== АСИНХРОННОЕ ОБНОВЛЕНИЕ СТАТУСОВ =====');
  List<Future> futures = [];

  library.forEach((book) {
    if (book.status == BookStatus.repair) {
      futures.add(book.changeStatus(BookStatus.available));
    }
  });

  if (futures.isNotEmpty) {
    await Future.wait(futures);
    print('\n--- Обновлённый список ---');
    library.forEach((book) => book.printInfo());
  }

  // 9. Демонстрация extension
  print('\nСтатусы с эмодзи:');
  BookStatus.values.forEach((status) {
    print('${status.emoji} – ${status.description}');
  });
}