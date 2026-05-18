// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'books_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BooksSearchDto _$BooksSearchDtoFromJson(Map<String, dynamic> json) =>
    BooksSearchDto(
      docs: (json['docs'] as List<dynamic>?)
          ?.map((e) => BookDocDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      numFound: (json['numFound'] as num?)?.toInt(),
    );

BookDocDto _$BookDocDtoFromJson(Map<String, dynamic> json) => BookDocDto(
  key: json['key'] as String?,
  title: json['title'] as String?,
  authorName: (json['author_name'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  firstPublishYear: (json['first_publish_year'] as num?)?.toInt(),
  coverI: (json['cover_i'] as num?)?.toInt(),
  subject: (json['subject'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);
