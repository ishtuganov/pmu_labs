import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pmu_labs/components/utils/debounce.dart';
import 'package:pmu_labs/presentation/details_page/details_page.dart';
import 'package:pmu_labs/presentation/home_page/bloc/bloc.dart';
import 'package:pmu_labs/presentation/home_page/bloc/events.dart';
import 'package:pmu_labs/presentation/home_page/bloc/state.dart';
import 'package:pmu_labs/repositories/library_repository.dart';

part '../../domain/models/card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Моя библиотека'),
      ),
      body: const _Body(),
    );
  }
}

class _Body extends StatefulWidget {
  const _Body();

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  final searchController = TextEditingController(text: 'толстой');
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeBloc>().add(const HomeLoadDataEvent());
    });
    scrollController.addListener(_onNextPageListener);
  }

  void _onNextPageListener() {
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.position.pixels;

    if (currentScroll >= maxScroll * 0.7) {
      final bloc = context.read<HomeBloc>();
      final state = bloc.state;

      if (state.data?.nextPage != null &&
          !state.isLoading &&
          !state.isPaginationLoading) {
        bloc.add(
          HomeLoadDataEvent(
            search: searchController.text,
            nextPage: state.data?.nextPage,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: CupertinoSearchTextField(
            controller: searchController,
            placeholder: 'Автор, название, жанр...',
            onChanged: (search) {
              final trimmed = search.trim();
              if (trimmed.isNotEmpty &&
                  trimmed.length < LibraryRepository.minQueryLength) {
                return;
              }
              Debounce.run(
                () => context.read<HomeBloc>().add(
                      HomeLoadDataEvent(search: search),
                    ),
              );
            },
          ),
        ),
        BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state.error != null) {
              return Expanded(
                child: Center(
                  child: Text(
                    state.error ?? '',
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
            if (state.isLoading) {
              return const Expanded(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final items = state.data?.data;
            if (items == null || items.isEmpty) {
              return const Expanded(
                child: Center(child: Text('Ничего не найдено')),
              );
            }
            return Expanded(
              child: RefreshIndicator(
                onRefresh: _onRefresh,
                child: ListView.builder(
                  controller: scrollController,
                  padding: EdgeInsets.zero,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final data = items[index];
                    return _Card.fromData(
                      data,
                      onLike: (title, isLiked) =>
                          _showSnackBar(context, title, isLiked),
                      onTap: () => _navToDetails(context, data),
                    );
                  },
                ),
              ),
            );
          },
        ),
        BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) => state.isPaginationLoading
              ? const Padding(
                  padding: EdgeInsets.all(8),
                  child: CircularProgressIndicator(),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Future<void> _onRefresh() {
    context.read<HomeBloc>().add(
          HomeLoadDataEvent(search: searchController.text),
        );
    return Future.value();
  }

  void _navToDetails(BuildContext context, CardData data) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => DetailsPage(data)),
    );
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isLiked
                ? 'Книга «$title» добавлена в избранное'
                : 'Книга «$title» удалена из избранного',
          ),
          backgroundColor: isLiked ? Colors.green : Colors.grey.shade700,
          duration: const Duration(seconds: 2),
        ),
      );
    });
  }
}
