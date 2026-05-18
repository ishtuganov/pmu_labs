import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pmu_labs/presentation/home_page/bloc/events.dart';
import 'package:pmu_labs/presentation/home_page/bloc/state.dart';
import 'package:pmu_labs/repositories/library_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final LibraryRepository repo;

  HomeBloc(this.repo) : super(const HomeState()) {
    on<HomeLoadDataEvent>(_onLoadData);
  }

  Future<void> _onLoadData(
    HomeLoadDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (event.nextPage == null) {
      emit(state.copyWith(isLoading: true, clearError: true));
    } else {
      emit(state.copyWith(isPaginationLoading: true, clearError: true));
    }

    final trimmedSearch = event.search?.trim() ?? '';
    if (trimmedSearch.isNotEmpty &&
        trimmedSearch.length < LibraryRepository.minQueryLength &&
        event.nextPage == null) {
      emit(state.copyWith(isLoading: false, isPaginationLoading: false));
      return;
    }

    String? error;

    final data = await repo.loadData(
      q: event.search,
      page: event.nextPage ?? 1,
      onError: (e) => error = e,
    );

    if (event.nextPage != null && data != null) {
      data.data?.insertAll(0, state.data?.data ?? []);
    }

    emit(
      state.copyWith(
        isLoading: false,
        isPaginationLoading: false,
        data: data,
        error: error,
      ),
    );
  }
}
