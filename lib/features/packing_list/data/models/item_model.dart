class ItemModel {
  final String id;
  final String name;
  final String category; // e.g., Clothes, Electronics, Documents
  bool isPacked;

  ItemModel({
    required this.id,
    required this.name,
    required this.category,
    this.isPacked = false,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'category': category, 'isPacked': isPacked};
  }

  factory ItemModel.fromMap(Map<String, dynamic> map) {
    return ItemModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? 'General',
      isPacked: map['isPacked'] ?? false,
    );
  }
}
