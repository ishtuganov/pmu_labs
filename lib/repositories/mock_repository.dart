import 'package:pmu_labs/domain/models/home.dart';
import 'package:pmu_labs/presentation/home_page/home_page.dart';
import 'package:pmu_labs/repositories/api_interface.dart';

class MockRepository implements ApiInterface {
  @override
  Future<HomeData?> loadData({
    OnErrorCallback? onError,
    String? q,
    int page = 1,
    int pageSize = 20,
  }) async {
    final books = [
      CardData(
        'Война и мир',
        descriptionText: 'Лев Толстой · 1869',
        imageUrl: 'assets/images/war_and_peace.jpg',
        author: 'Лев Толстой',
        year: 1869,
        genre: 'Роман-эпопея',
      ),
      CardData(
        'Мастер и Маргарита',
        descriptionText: 'Михаил Булгаков · 1967',
        imageUrl: 'assets/images/master_and_margarita.jpg',
        author: 'Михаил Булгаков',
        year: 1967,
        genre: 'Мистика',
      ),
      CardData(
        'Преступление и наказание',
        descriptionText: 'Фёдор Достоевский · 1866',
        imageUrl: 'assets/images/crime_and_punishment.jpg',
        author: 'Фёдор Достоевский',
        year: 1866,
        genre: 'Психологический роман',
      ),
      CardData(
        '1984',
        descriptionText: 'Джордж Оруэлл · 1949',
        imageUrl: 'assets/images/1984.jpg',
        author: 'Джордж Оруэлл',
        year: 1949,
        genre: 'Антиутопия',
      ),
      CardData(
        'Маленький принц',
        descriptionText: 'Антуан де Сент-Экзюпери · 1943',
        imageUrl: 'assets/images/little_prince.jpg',
        author: 'Антуан де Сент-Экзюпери',
        year: 1943,
        genre: 'Сказка',
      ),
      CardData(
        'Евгений Онегин',
        descriptionText: 'Александр Пушкин · 1833',
        imageUrl: 'assets/images/onegin.jpg',
        author: 'Александр Пушкин',
        year: 1833,
        genre: 'Роман в стихах',
      ),
    ];

    return HomeData(data: books, nextPage: null);
  }
}
