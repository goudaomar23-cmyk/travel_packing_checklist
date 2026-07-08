import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_progress_bar.dart';
import '../widgets/checklist_item_tile.dart';
import '../../data/local_storage.dart';
import '../../data/models/trip_model.dart';
import '../../data/models/item_model.dart';

class TripDetailsView extends StatefulWidget {
  final TripModel trip;
  const TripDetailsView({super.key, required this.trip});

  @override
  State<TripDetailsView> createState() => _TripDetailsViewState();
}

class _TripDetailsViewState extends State<TripDetailsView> {
  late TripModel _currentTrip;
  final TextEditingController _itemController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _currentTrip = widget.trip;
  }

  void _toggleItem(ItemModel item) async {
    setState(() {
      item.isPacked = !item.isPacked;
    });
    await PackingLocalStorage.saveTrip(_currentTrip);
  }

  void _addNewItem() async {
    if (_itemController.text.trim().isEmpty) return;

    final newItem = ItemModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _itemController.text.trim(),
      category: 'General',
    );

    setState(() {
      _currentTrip.items.add(newItem);
    });

    await PackingLocalStorage.saveTrip(_currentTrip);
    _itemController.clear();
  }

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sortedItems = List<ItemModel>.from(_currentTrip.items)
      ..sort((a, b) => (a.isPacked ? 1 : 0).compareTo(b.isPacked ? 1 : 0));

    final progress = _currentTrip.packingProgress;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: Text(
          _currentTrip.title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.secondaryDark,
              borderRadius: BorderRadius.circular(16),
            ),
            child: CustomProgressBar(progress: progress),
          ),
          Expanded(
            child: sortedItems.isEmpty
                ? const Center(
                    child: Text(
                      'No items added yet.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 16,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: sortedItems.length,
                    itemBuilder: (context, index) {
                      final item = sortedItems[index];
                      return ChecklistItemTile(
                        item: item,
                        onChanged: (bool? value) => _toggleItem(item),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    style: const TextStyle(color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Add new item...',
                      hintStyle: const TextStyle(
                        color: AppColors.textSecondary,
                      ),
                      fillColor: AppColors.secondaryDark,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _addNewItem,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentTeal,
                    foregroundColor: AppColors.textPrimary,
                    padding: const EdgeInsets.all(14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Icon(Icons.add, size: 24),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
