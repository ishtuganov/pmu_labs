import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pmu_labs/presentation/details_page/details_page.dart';
import 'package:pmu_labs/repositories/library_repository.dart';

part '../../domain/models/card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: const Body(),
    );
  }
}

class Body extends StatefulWidget {
  const Body({super.key});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  final _searchController = TextEditingController(text: 'толстой');
  final _repository = LibraryRepository();
  Future<List<CardData>?>? _dataFuture;

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadBooks() {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;

    setState(() {
      _dataFuture = _repository.loadData(query: query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: 'Поиск книг',
                    hintText: 'Автор, название, жанр...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _loadBooks(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: _loadBooks,
                icon: const Icon(Icons.search),
                tooltip: 'Найти',
              ),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<CardData>?>(
            future: _dataFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError || snapshot.data == null) {
                return const Center(
                  child: Text('Не удалось загрузить книги. Проверьте интернет.'),
                );
              }
              final books = snapshot.data!;
              if (books.isEmpty) {
                return const Center(child: Text('Ничего не найдено'));
              }
              return ListView(
                children: books
                    .map(
                      (data) => _Card.fromData(
                        data,
                        onLike: (title, isLiked) =>
                            _showSnackBar(context, title, isLiked),
                        onTap: () => _navToDetails(context, data),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ),
      ],
    );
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
