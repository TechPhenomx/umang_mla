import 'package:flutter/material.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  _NewsScreenState createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final List<NewsItem> _newsItems = [
    NewsItem(
      title: 'BJP Announces New Development Scheme',
      description: 'The BJP government has announced a new development scheme for rural areas focusing on infrastructure and employment.',
      date: '2023-11-15',
      category: 'Government Scheme',
    ),
    NewsItem(
      title: 'PM Modi Inaugurates New Highway Project',
      description: 'Prime Minister Narendra Modi inaugurated a new highway project that will connect several districts and reduce travel time significantly.',
      date: '2023-11-10',
      category: 'Infrastructure',
    ),
    NewsItem(
      title: 'MLA Announces Scholarship Program',
      description: 'Our local MLA has announced a new scholarship program for students from economically weaker sections.',
      date: '2023-11-05',
      category: 'Education',
    ),
    NewsItem(
      title: 'BJP Wins Local Elections',
      description: 'BJP has won the recent local elections with a significant majority, showing people\'s trust in the party.',
      date: '2023-10-28',
      category: 'Election',
    ),
    NewsItem(
      title: 'New Health Center Inaugurated',
      description: 'A new health center has been inaugurated in the district, providing better healthcare facilities to residents.',
      date: '2023-10-20',
      category: 'Healthcare',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News & Updates'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _newsItems.length,
        itemBuilder: (context, index) {
          final news = _newsItems[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(
                        label: Text(
                          news.category,
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.orange,
                      ),
                      const Spacer(),
                      Text(
                        news.date,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    news.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    news.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class NewsItem {
  final String title;
  final String description;
  final String date;
  final String category;

  NewsItem({
    required this.title,
    required this.description,
    required this.date,
    required this.category,
  });
}