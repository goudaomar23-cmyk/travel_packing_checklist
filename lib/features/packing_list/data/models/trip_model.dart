import 'item_model.dart';

class TripModel {
  final String id;
  final String title;
  final String type;
  final DateTime date;
  final List<ItemModel> items;

  TripModel({
    required this.id,
    required this.title,
    required this.type,
    required this.date,
    required this.items,
  });

  double get packingProgress {
    if (items.isEmpty) return 0.0;
    final packedItems = items.where((item) => item.isPacked).length;
    return packedItems / items.length;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'date': date.toIso8601String(),
      'items': items.map((item) => item.toMap()).toList(),
    };
  }

  factory TripModel.fromMap(Map<dynamic, dynamic> map) {
    return TripModel(
      id: map['id'] as String,
      title: map['title'] as String,
      type: map['type'] as String,
      date: DateTime.parse(map['date'] as String),
      items:
          (map['items'] as List<dynamic>?)
              ?.map(
                (item) =>
                    ItemModel.fromMap(Map<String, dynamic>.from(item as Map)),
              )
              .toList() ??
          [],
    );
  }
}
