import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:file_share/core/constants/app_colors.dart';
import 'package:file_share/core/constants/app_sizes.dart';
import 'package:file_share/core/utils/permission_utils.dart';
import 'package:file_share/core/utils/responsive.dart';
import 'package:file_share/presentation/screens/connect_screen.dart';
import 'package:file_share/presentation/widgets/custom_button.dart';
import 'package:file_share/presentation/widgets/file_category_grid.dart';
import 'package:file_share/presentation/widgets/file_preview_list.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> selectedFiles = [];
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    final horizontalPadding = Responsive.horizontalPadding(context);
    final verticalPadding = Responsive.verticalPadding(context);

    log("-----${selectedFiles.length}");
    return Scaffold(
      appBar: AppBar(
        title: Text("File Sharing"),
        centerTitle: true,
        backgroundColor: isDarkMode
            ? AppColors.darkBackground
            : AppColors.lightBackground,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              AppGaps.h50(context),
              CustomButton(ontap: () {}, title: "Send"),
              AppGaps.h32(context),
              CustomButton(
                ontap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ConnectScreen()),
                  );
                },
                title: "Receive",
              ),
              if (selectedFiles.isNotEmpty) AppGaps.h40(context),
              if (selectedFiles.isNotEmpty)
                if (selectedFiles.isNotEmpty)
                  FilePreviewList(
                    files: selectedFiles,
                    onRemove: (index) {
                      setState(() {
                        selectedFiles.removeAt(index);
                      });
                    },
                  ),

              AppGaps.h40(context),
              FileCategoryGrid(
                onSelect: (category) => _openCategory(context, category),
              ),
              AppGaps.h12(context),
            ],
          ),
        ),
      ),
    );
  }

  // Handles file picker for each category
  Future<void> _openCategory(BuildContext context, String category) async {
    final bool status = await PermissionUtils.requestStoragePermission();
    if (status) {
      FileType fileType = FileType.any;

      switch (category) {
        case 'Music':
          fileType = FileType.audio;
          break;
        case 'Photo':
          fileType = FileType.image;
          break;
        case 'Video':
          fileType = FileType.video;
          break;
        case 'Document':
          fileType = FileType.custom;
          break;
        case 'All':
          fileType = FileType.any;
          break;
        case 'Folder':
          // Pick a folder instead of files
          final folderPath = await FilePicker.platform.getDirectoryPath();
          if (folderPath != null) {
            log(folderPath);
            setState(() => selectedFiles = [folderPath]);
          }
          return;
      }

      // Handle custom extensions
      List<String>? allowedExtensions;
      if (category == 'Document') {
        allowedExtensions = ['pdf', 'doc', 'docx', 'ppt', 'xls', 'txt'];
      } else if (category == 'Apps') {
        allowedExtensions = ['apk'];
      }

      final result = await FilePicker.platform.pickFiles(
        type: fileType,
        allowMultiple: true,
        allowedExtensions: allowedExtensions,
      );

      if (result != null && result.files.isNotEmpty && context.mounted) {
        setState(() {
          for (var file in result.files) {
            // file.path contains the full path
            if (file.path != null && !selectedFiles.contains(file.path)) {
              selectedFiles.add(file.path!); // <-- store full path
            }
          }
        });
      }
    }
  }
}
