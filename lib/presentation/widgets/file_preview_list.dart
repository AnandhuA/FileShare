import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

class FilePreviewList extends StatelessWidget {
  final List<String> files;
  final void Function(int index) onRemove;

  const FilePreviewList({
    super.key,
    required this.files,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        itemCount: files.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final filePath = files[index];
          final fileName = p.basename(filePath);
          bool isImage =
              fileName.endsWith('.jpg') ||
              fileName.endsWith('.jpeg') ||
              fileName.endsWith('.png');
          IconData icon;

          // Determine file type
          if (fileName.endsWith('.jpg') ||
              fileName.endsWith('.jpeg') ||
              fileName.endsWith('.png')) {
            icon = Icons.image;
          } else if (fileName.endsWith('.mp3') || fileName.endsWith('.wav')) {
            icon = Icons.music_note;
          } else if (fileName.endsWith('.mp4') || fileName.endsWith('.mov')) {
            icon = Icons.videocam;
          } else if (fileName.endsWith('.pdf') ||
              fileName.endsWith('.doc') ||
              fileName.endsWith('.docx') ||
              fileName.endsWith('.ppt') ||
              fileName.endsWith('.xls') ||
              fileName.endsWith('.txt')) {
            icon = Icons.description;
          } else {
            icon = Icons.insert_drive_file;
          }

          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      isImage
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                File(filePath),
                                width: 45,
                                height: 45,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Icon(icon, size: 40, color: Colors.grey),
                      const SizedBox(height: 4),
                      Flexible(
                        child: Text(
                          fileName,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => onRemove(index),
                    child: const CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Icon(Icons.close, size: 14, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
