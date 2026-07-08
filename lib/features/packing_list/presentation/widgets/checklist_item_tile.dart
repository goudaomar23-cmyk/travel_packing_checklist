import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/item_model.dart';

class ChecklistItemTile extends StatelessWidget {
  final ItemModel item;
  final ValueChanged<bool?> onChanged;

  const ChecklistItemTile({
    super.key,
    required this.item,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.secondaryDark,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: CheckboxListTile(
        title: Text(
          item.name,
          style: TextStyle(
            color: item.isPacked
                ? AppColors.textSecondary
                : AppColors.textPrimary,
            decoration: item.isPacked ? TextDecoration.lineThrough : null,
            fontSize: 16,
          ),
        ),
        value: item.isPacked,
        activeColor: AppColors.accentTeal,
        checkColor: AppColors.textPrimary,
        onChanged: onChanged,
        controlAffinity: ListTileControlAffinity.leading,
      ),
    );
  }
}
