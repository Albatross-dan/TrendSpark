import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/trend.dart';

// This provider allows HomeScreen to access the FirestoreService
final firestoreServiceProvider = Provider((ref) => FirestoreService());

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Fetches the stream of trends from your 'trends' collection in Firebase
  Stream<List<Trend>> getTrendsStream() {
    return _db.collection('trends').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Trend.fromFirestore(doc);
      }).toList();
    });
  }
}
