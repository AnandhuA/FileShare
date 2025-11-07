import 'package:file_share/core/constants/app_colors.dart';
import 'package:file_share/core/constants/app_sizes.dart';
import 'package:file_share/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class FileCategoryGrid extends StatelessWidget {
  final void Function(String category)? onSelect;

  const FileCategoryGrid({super.key, this.onSelect});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    final items = [
      {'icon': Icons.file_copy, 'label': 'All'},
      {'icon': Icons.music_note, 'label': 'Music'},
      {'icon': Icons.photo, 'label': 'Photo'},
      {'icon': Icons.video_library, 'label': 'Video'},
      {'icon': Icons.folder, 'label': 'Folder'},
      {'icon': Icons.description, 'label': 'Document'},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDarkMode ? AppColors.boderWhite : AppColors.boderBlack,
        ),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return InkWell(
                onTap: () => onSelect?.call(item['label'] as String),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item['icon'] as IconData,
                      size: Responsive.iconSize(context),
                    ),
                    AppGaps.h8(context),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 14),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
