import 'package:dio/dio.dart';
import 'package:pmu_labs/data/dtos/books_dto.dart';
import 'package:pmu_labs/data/mappers/books_mapper.dart';
import 'package:pmu_labs/presentation/home_page/home_page.dart';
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

  @override
  Future<List<CardData>?> loadData({String query = 'толстой'}) async {
    try {
      final Response<dynamic> response = await _dio.get<Map<dynamic, dynamic>>(
        '$_baseUrl/search.json',
        queryParameters: {
          'q': query,
          'limit': 20,
        },
      );

      final BooksSearchDto dto =
          BooksSearchDto.fromJson(response.data as Map<String, dynamic>);
      return dto.docs?.map((e) => e.toDomain()).toList();
    } on DioException {
      return null;
    }
  }
}
