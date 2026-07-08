import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/local_storage.dart';
import '../../data/models/trip_model.dart';
import '../../data/models/item_model.dart';

class AddTripView extends StatefulWidget {
  const AddTripView({super.key});

  @override
  State<AddTripView> createState() => _AddTripViewState();
}

class _AddTripViewState extends State<AddTripView> {
  final TextEditingController _titleController = TextEditingController();
  final List<String> _tripTypes = [
    'Beach',
    'Business',
    'City Tour',
    'Adventure',
    'General',
  ];
  late String _selectedType;

  @override
  void initState() {
    super.initState();
    _selectedType = _tripTypes.last;
  }

  void _saveTrip() async {
    if (_titleController.text.trim().isEmpty) return;

    List<ItemModel> predefinedItems = [];

    if (_selectedType == 'Beach') {
      predefinedItems = [
        ItemModel(id: 'b1', name: 'Swimwear', category: 'Beach'),
        ItemModel(id: 'b2', name: 'Sunglasses', category: 'Beach'),
        ItemModel(id: 'b3', name: 'Sunscreen / Sunblock', category: 'Beach'),
        ItemModel(id: 'b4', name: 'Beach Towel', category: 'Beach'),
        ItemModel(id: 'b5', name: 'Flip Flops / Sandals', category: 'Beach'),
        ItemModel(id: 'b6', name: 'Beach Bag', category: 'Beach'),
        ItemModel(id: 'b7', name: 'Sun Hat / Cap', category: 'Beach'),
        ItemModel(id: 'b8', name: 'Waterproof Phone Pouch', category: 'Beach'),
        ItemModel(id: 'b9', name: 'After-Sun Lotion', category: 'Beach'),
        ItemModel(id: 'b10', name: 'Shorts & T-shirts', category: 'Beach'),
        ItemModel(id: 'b11', name: 'Light Hoodie for night', category: 'Beach'),
        ItemModel(id: 'b12', name: 'Power Bank', category: 'Beach'),
        ItemModel(id: 'b13', name: 'Insulated Water Bottle', category: 'Beach'),
        ItemModel(id: 'b14', name: 'Earphones / AirPods', category: 'Beach'),
        ItemModel(id: 'b15', name: 'Personal ID & Wallet', category: 'Beach'),
      ];
    } else if (_selectedType == 'Business') {
      predefinedItems = [
        ItemModel(
          id: 'bu1',
          name: 'Formal Suits / Blazers',
          category: 'Business',
        ),
        ItemModel(id: 'bu2', name: 'Ironed Dress Shirts', category: 'Business'),
        ItemModel(id: 'bu3', name: 'Tie & Pocket Square', category: 'Business'),
        ItemModel(
          id: 'bu4',
          name: 'Formal Shoes & Socks',
          category: 'Business',
        ),
        ItemModel(id: 'bu5', name: 'Laptop & Charger', category: 'Business'),
        ItemModel(id: 'bu6', name: 'Business Cards', category: 'Business'),
        ItemModel(id: 'bu7', name: 'Notebook & Pen', category: 'Business'),
        ItemModel(
          id: 'bu8',
          name: 'Passport & Visa copies',
          category: 'Business',
        ),
        ItemModel(id: 'bu9', name: 'Work ID / Badge', category: 'Business'),
        ItemModel(id: 'bu10', name: 'Travel Adapter', category: 'Business'),
        ItemModel(
          id: 'bu11',
          name: 'Deodorant / Perfume',
          category: 'Business',
        ),
        ItemModel(id: 'bu12', name: 'Lint Roller', category: 'Business'),
        ItemModel(id: 'bu13', name: 'Watch', category: 'Business'),
        ItemModel(
          id: 'bu14',
          name: 'Presentation Clicker',
          category: 'Business',
        ),
        ItemModel(
          id: 'bu15',
          name: 'Cash & Credit Cards',
          category: 'Business',
        ),
      ];
    } else if (_selectedType == 'City Tour') {
      predefinedItems = [
        ItemModel(
          id: 'c1',
          name: 'Comfortable Sneakers',
          category: 'City Tour',
        ),
        ItemModel(id: 'c2', name: 'Power Bank & Cables', category: 'City Tour'),
        ItemModel(
          id: 'c3',
          name: 'Hand Sanitizer / Wipes',
          category: 'City Tour',
        ),
        ItemModel(id: 'c4', name: 'Light Backpack', category: 'City Tour'),
        ItemModel(id: 'c5', name: 'Water Bottle', category: 'City Tour'),
        ItemModel(id: 'c6', name: 'Camera & Charger', category: 'City Tour'),
        ItemModel(
          id: 'c7',
          name: 'Comfy Jeans / Cargoes',
          category: 'City Tour',
        ),
        ItemModel(
          id: 'c8',
          name: 'Light Jacket / Windbreaker',
          category: 'City Tour',
        ),
        ItemModel(id: 'c9', name: 'Face Tissues', category: 'City Tour'),
        ItemModel(
          id: 'c10',
          name: 'City Pass / Tickets',
          category: 'City Tour',
        ),
        ItemModel(
          id: 'c11',
          name: 'Chewing Gum / Mints',
          category: 'City Tour',
        ),
        ItemModel(id: 'c12', name: 'Lip Balm', category: 'City Tour'),
        ItemModel(id: 'c13', name: 'Pocket Umbrella', category: 'City Tour'),
        ItemModel(id: 'c14', name: 'Sunglasses', category: 'City Tour'),
        ItemModel(
          id: 'c15',
          name: 'Cash in local currency',
          category: 'City Tour',
        ),
      ];
    } else if (_selectedType == 'Adventure') {
      predefinedItems = [
        ItemModel(
          id: 'a1',
          name: 'Hiking Shoes / Boots',
          category: 'Adventure',
        ),
        ItemModel(id: 'a2', name: 'Durable Backpack', category: 'Adventure'),
        ItemModel(
          id: 'a3',
          name: 'Hydration Bladder / Bottle',
          category: 'Adventure',
        ),
        ItemModel(id: 'a4', name: 'First Aid Kit', category: 'Adventure'),
        ItemModel(
          id: 'a5',
          name: 'Flashlight / Headlamp',
          category: 'Adventure',
        ),
        ItemModel(
          id: 'a6',
          name: 'Insect Repellent Spray',
          category: 'Adventure',
        ),
        ItemModel(
          id: 'a7',
          name: 'Multi-tool / Pocket Knife',
          category: 'Adventure',
        ),
        ItemModel(id: 'a8', name: 'Quick-dry Towel', category: 'Adventure'),
        ItemModel(id: 'a9', name: 'Raincoat / Poncho', category: 'Adventure'),
        ItemModel(
          id: 'a10',
          name: 'Extra Socks (Thick)',
          category: 'Adventure',
        ),
        ItemModel(
          id: 'a11',
          name: 'Matchstick / Lighter',
          category: 'Adventure',
        ),
        ItemModel(id: 'a12', name: 'Snack Bars / Nuts', category: 'Adventure'),
        ItemModel(
          id: 'a13',
          name: 'Compass / GPS Device',
          category: 'Adventure',
        ),
        ItemModel(id: 'a14', name: 'Whistle', category: 'Adventure'),
        ItemModel(id: 'a15', name: 'Trash Bags', category: 'Adventure'),
      ];
    }

    final newTrip = TripModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      type: _selectedType,
      date: DateTime.now(),
      items: predefinedItems,
    );

    await PackingLocalStorage.saveTrip(newTrip);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: const Text(
          'Plan New Trip',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Where are you going?',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: 'e.g., Summer in Dahab, Dubai Business...',
                hintStyle: const TextStyle(color: AppColors.textSecondary),
                fillColor: AppColors.secondaryDark,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Trip Type',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.secondaryDark,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedType,
                  dropdownColor: AppColors.secondaryDark,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.textSecondary,
                  ),
                  isExpanded: true,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                  ),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedType = newValue;
                      });
                    }
                  },
                  items: _tripTypes.map<DropdownMenuItem<String>>((
                    String value,
                  ) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _saveTrip,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentTeal,
                  foregroundColor: AppColors.textPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Create Trip Portfolio',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
