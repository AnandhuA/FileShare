import 'package:file_share/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_radar_animation/flutter_radar_animation.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class RadarWidget extends StatelessWidget {
  const RadarWidget({super.key});

  @override
  Widget build(BuildContext context) {
     final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final radarSize = size.width * 0.7;
    final rippleSize = size.width * 0.6;
    bool isDarkMode = theme.brightness == Brightness.dark;
    return Stack(
        children: [
          SpinKitPulse(size: 50, color: Colors.black),
          SpinKitRipple(
            color: isDarkMode
                ? AppColors.radarWhite
                : AppColors.radarBlack,
            borderWidth: 1,
            size: rippleSize,
            duration: Duration(seconds: 3),
          ),
          Center(
            child: RadarAnimation(
              size: radarSize,
              centerDotSize: radarSize * 0.02,
              sweepWidth: radarSize * 0.08,
              numberOfCircles: 6,
              circleColor: isDarkMode
                  ? AppColors.radarWhite
                  : AppColors.radarBlack,
              sweepStyle: RadarSweepStyle.gradient,
              duration: Duration(seconds: 3),
              sweepColor: isDarkMode
                  ? AppColors.radarWhite
                  : AppColors.radarBlack,
              centerDotColor:isDarkMode
                  ? AppColors.radarWhite
                  : AppColors.radarBlack,
              backgroundColor: Colors.transparent,
              gradientColors: isDarkMode
                  ? [AppColors.radarWhite]
                  : [AppColors.radarBlack],
            ),
          ),
        ],
      );
  }
}