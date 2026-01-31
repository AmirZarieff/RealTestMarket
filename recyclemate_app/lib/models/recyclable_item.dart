import 'package:cloud_firestore/cloud_firestore.dart';

/// Model for a recyclable item
class RecyclableItem {
  final String id;
  final String name;
  final String category;
  final String recyclingType; // recyclable, non-recyclable, special-handling
  final String disposalInstructions;
  final String tips;
  final String commonMistakes;
  final DateTime createdAt;

  RecyclableItem({
    required this.id,
    required this.name,
    required this.category,
    required this.recyclingType,
    required this.disposalInstructions,
    required this.tips,
    required this.commonMistakes,
    required this.createdAt,
  });

  factory RecyclableItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RecyclableItem(
      id: doc.id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      recyclingType: data['recyclingType'] ?? '',
      disposalInstructions: data['disposalInstructions'] ?? '',
      tips: data['tips'] ?? '',
      commonMistakes: data['commonMistakes'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'recyclingType': recyclingType,
      'disposalInstructions': disposalInstructions,
      'tips': tips,
      'commonMistakes': commonMistakes,
      'createdAt': createdAt,
    };
  }
}
