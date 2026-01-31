import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recyclable_item.dart';

/// Service for searching and querying recyclable items from Firestore
class ItemSearchService {
  static final ItemSearchService _instance = ItemSearchService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _collectionName = 'recyclable_items';

  factory ItemSearchService() {
    return _instance;
  }

  ItemSearchService._internal();

  Future<List<RecyclableItem>> searchByName(String query) async {
    try {
      if (query.isEmpty) {
        return [];
      }

      final querySnapshot = await _firestore
          .collection(_collectionName)
          .where('name', isGreaterThanOrEqualTo: query.toLowerCase())
          .where('name', isLessThan: '${query.toLowerCase()}z')
          .limit(20)
          .get();

      return querySnapshot.docs
          .map((doc) => RecyclableItem.fromFirestore(doc))
          .toList();
    } catch (e) {
      print('Error searching items by name: $e');
      return [];
    }
  }

  Future<List<RecyclableItem>> searchByCategory(String category) async {
    try {
      final querySnapshot = await _firestore
          .collection(_collectionName)
          .where('category', isEqualTo: category.toLowerCase())
          .get();

      return querySnapshot.docs
          .map((doc) => RecyclableItem.fromFirestore(doc))
          .toList();
    } catch (e) {
      print('Error searching items by category: $e');
      return [];
    }
  }

  Future<List<RecyclableItem>> advancedSearch({
    String? nameQuery,
    String? category,
    String? recyclingType,
    int limit = 20,
  }) async {
    try {
      Query query = _firestore.collection(_collectionName);

      if (category != null && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category.toLowerCase());
      }

      if (recyclingType != null && recyclingType.isNotEmpty) {
        query = query.where(
          'recyclingType',
          isEqualTo: recyclingType.toLowerCase(),
        );
      }

      final results = await query.limit(limit).get();
      var items = results.docs
          .map((doc) => RecyclableItem.fromFirestore(doc))
          .toList();

      if (nameQuery != null && nameQuery.isNotEmpty) {
        final lowerQuery = nameQuery.toLowerCase();
        items = items
            .where((item) => item.name.toLowerCase().contains(lowerQuery))
            .toList();
      }

      return items;
    } catch (e) {
      print('Error in advanced search: $e');
      return [];
    }
  }

  /// Seed sample data for testing (only runs if collection is empty)
  Future<bool> seedSampleData() async {
    try {
      final collection = _firestore.collection(_collectionName);
      final existing = await collection.limit(1).get();

      if (existing.docs.isNotEmpty) {
        return false;
      }

      final sampleItems = [
        {
          'name': 'plastic bottle',
          'category': 'plastic',
          'recyclingType': 'recyclable',
          'disposalInstructions':
              'Rinse and place in the plastic recycling bin.',
          'tips': 'Remove caps and labels before recycling.',
          'commonMistakes': 'Do not recycle bottles with food residue.',
        },
        {
          'name': 'glass jar',
          'category': 'glass',
          'recyclingType': 'recyclable',
          'disposalInstructions': 'Rinse and place in the glass bin.',
          'tips': 'Remove lids and rinse thoroughly.',
          'commonMistakes': 'Do not recycle broken glass or mirrors.',
        },
        {
          'name': 'cardboard box',
          'category': 'paper',
          'recyclingType': 'recyclable',
          'disposalInstructions':
              'Flatten and place in the paper recycling bin.',
          'tips': 'Remove tape and plastic before recycling.',
          'commonMistakes': 'Do not recycle wet or greasy cardboard.',
        },
        {
          'name': 'aluminum can',
          'category': 'metal',
          'recyclingType': 'recyclable',
          'disposalInstructions': 'Rinse and place in the metal bin.',
          'tips': 'Crush cans to save space.',
          'commonMistakes': 'Do not recycle cans with food residue.',
        },
        {
          'name': 'battery',
          'category': 'e-waste',
          'recyclingType': 'special handling',
          'disposalInstructions':
              'Drop off at certified e-waste collection points.',
          'tips': 'Store used batteries in a dry container.',
          'commonMistakes': 'Never throw batteries in regular trash.',
        },
      ];

      for (final item in sampleItems) {
        await collection.add({
          ...item,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      return true;
    } catch (e) {
      print('Error seeding sample data: $e');
      return false;
    }
  }
}
