import 'package:cloud_firestore/cloud_firestore.dart';

enum TrendCategory {
  people,
  songs,
  tiktok,
  challenges,
  memes,
  movies,
  tech,
  social
}

class Trend {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final TrendCategory category;
  final String country; // 'Global' or specific country code
  final String continent;
  final int popularityScore;
  final DateTime createdAt;
  final bool isRising; // Velocity indicator

  Trend({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.country,
    required this.continent,
    required this.popularityScore,
    required this.createdAt,
    this.isRising = false,
  });

  factory Trend.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Trend(
      id: doc.id,
      title: data['title'] ?? 'Unknown Trend',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      category: TrendCategory.values.firstWhere(
          (e) => e.name == data['category'],
          orElse: () => TrendCategory.social),
      country: data['country'] ?? 'Global',
      continent: data['continent'] ?? 'Global',
      popularityScore: data['popularityScore'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      isRising: data['isRising'] ?? false,
    );
  }
}
