import 'package:flutter/material.dart';
import 'package:pmu_labs/presentation/home_page/home_page.dart';

class DetailsPage extends StatelessWidget {
  final CardData data;

  const DetailsPage(this.data, {super.key});

  Widget _buildCoverImage() {
    final url = data.imageUrl;
    if (url == null || url.isEmpty) {
      return ColoredBox(
        color: Colors.grey.shade200,
        child: Center(
          child: Icon(Icons.book, size: 64, color: Colors.grey.shade400),
        ),
      );
    }
    if (url.startsWith('assets/')) {
      return Image.asset(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            Icon(Icons.book, size: 64, color: Colors.grey.shade400),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) =>
          Icon(Icons.book, size: 64, color: Colors.grey.shade400),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          data.text,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 280,
              width: double.infinity,
              child: _buildCoverImage(),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.text,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  if (data.author != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.person_outline,
                            size: 20, color: Colors.grey.shade600),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            data.author!,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (data.year != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.calendar_today,
                            size: 18, color: Colors.grey.shade600),
                        const SizedBox(width: 8),
                        Text('${data.year} год'),
                      ],
                    ),
                  ],
                  if (data.genre != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.category,
                            size: 18, color: Colors.deepPurple),
                        const SizedBox(width: 8),
                        Expanded(child: Text(data.genre!)),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  Text(
                    data.descriptionText,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
