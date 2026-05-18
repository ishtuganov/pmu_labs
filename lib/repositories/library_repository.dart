import 'package:dio/dio.dart';
import 'package:pmu_labs/data/dtos/books_dto.dart';
import 'package:pmu_labs/data/mappers/books_mapper.dart';
import 'package:pmu_labs/domain/models/home.dart';
import 'package:pmu_labs/repositories/api_interface.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class LibraryRepository implements ApiInterface {
  static final Dio _dio = Dio()
    ..interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
      ),
    );

  static const String _baseUrl = 'https://openlibrary.org';

  /// Open Library отклоняет слишком короткие запросы (HTTP 422).
  static const int minQueryLength = 3;

  @override
  Future<HomeData?> loadData({
    OnErrorCallback? onError,
    String? q,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final trimmed = q?.trim() ?? '';
      final query = trimmed.isEmpty ? 'толстой' : trimmed;

      if (query.length < minQueryLength) {
        return HomeData(data: [], nextPage: null);
      }

      final Response<dynamic> response = await _dio.get<Map<dynamic, dynamic>>(
        '$_baseUrl/search.json',
        queryParameters: {
          'q': query,
          'page': page,
          'limit': pageSize,
        },
      );

      final BooksSearchDto dto =
          BooksSearchDto.fromJson(response.data as Map<String, dynamic>);
      return dto.toDomain(currentPage: page, pageSize: pageSize);
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        return HomeData(data: [], nextPage: null);
      }
      onError?.call('Не удалось загрузить книги. Проверьте интернет.');
      return null;
    }
  }
}
