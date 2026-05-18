import 'package:json_annotation/json_annotation.dart';

part 'books_dto.g.dart';

@JsonSerializable(createToJson: false)
class BooksSearchDto {
  final List<BookDocDto>? docs;

  @JsonKey(name: 'numFound')
  final int? numFound;

  const BooksSearchDto({this.docs, this.numFound});

  factory BooksSearchDto.fromJson(Map<String, dynamic> json) =>
      _$BooksSearchDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class BookDocDto {
  final String? key;
  final String? title;

  @JsonKey(name: 'author_name')
  final List<String>? authorName;

  @JsonKey(name: 'first_publish_year')
  final int? firstPublishYear;

  @JsonKey(name: 'cover_i')
  final int? coverI;

  final List<String>? subject;

  const BookDocDto({
    this.key,
    this.title,
    this.authorName,
    this.firstPublishYear,
    this.coverI,
    this.subject,
  });

  factory BookDocDto.fromJson(Map<String, dynamic> json) =>
      _$BookDocDtoFromJson(json);
}
