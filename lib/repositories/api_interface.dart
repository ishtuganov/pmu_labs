import 'package:pmu_labs/presentation/home_page/home_page.dart';

abstract class ApiInterface {
  Future<List<CardData>?> loadData({String query});
}
