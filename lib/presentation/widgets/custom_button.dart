import 'package:file_share/core/constants/app_colors.dart';
import 'package:file_share/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Function() ontap;
  final String title;
  const CustomButton({super.key, required this.ontap, required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    return TextButton(
      onPressed: ontap,

      style: TextButton.styleFrom(
        minimumSize: Size(double.infinity, Responsive.buttonHeight(context)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: BorderSide(
            color: isDarkMode
                ? AppColors.boderWhite
                : AppColors.boderBlack,
          ),
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: Responsive.fontSize(context, 20),
          color: isDarkMode
              ? AppColors.darkText
              : AppColors.lightText,
        ),
      ),
    );
  }
}
