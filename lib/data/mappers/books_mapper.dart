import 'package:pmu_labs/data/dtos/books_dto.dart';
import 'package:pmu_labs/domain/models/home.dart';
import 'package:pmu_labs/presentation/home_page/home_page.dart';

const _coverPlaceholder = 'https://covers.openlibrary.org/b/id/0-M.jpg';

extension BooksSearchDtoToModel on BooksSearchDto {
  HomeData toDomain({required int currentPage, required int pageSize}) {
    final items = docs?.map((e) => e.toDomain()).toList();
    int? nextPage;

    if (items != null &&
        items.length >= pageSize &&
        numFound != null &&
        currentPage * pageSize < numFound!) {
      nextPage = currentPage + 1;
    }

    return HomeData(data: items, nextPage: nextPage);
  }
}

extension BookDocDtoToModel on BookDocDto {
  CardData toDomain() {
    final author = authorName?.join(', ') ?? 'Неизвестный автор';
    final year = firstPublishYear;
    final genre = subject?.isNotEmpty == true ? subject!.first : null;
    final coverUrl = coverI != null
        ? 'https://covers.openlibrary.org/b/id/$coverI-M.jpg'
        : _coverPlaceholder;

    return CardData(
      title ?? 'Без названия',
      descriptionText: _makeDescriptionText(author, year),
      imageUrl: coverUrl,
      author: author,
      year: year,
      genre: genre,
    );
  }

  String _makeDescriptionText(String author, int? year) {
    if (year != null) {
      return '$author · $year';
    }
    return author;
  }
}
