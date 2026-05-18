import 'package:pmu_labs/data/dtos/books_dto.dart';
import 'package:pmu_labs/presentation/home_page/home_page.dart';

const _coverPlaceholder =
    'https://covers.openlibrary.org/b/id/0-M.jpg';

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
