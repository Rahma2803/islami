import 'package:flutter/material.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_styles.dart';

class RadioItem extends StatelessWidget {
  final String title;
  final bool isPlaying;
  final bool isMuted;
  final VoidCallback onPlayToggle;
  final VoidCallback onMuteToggle;

  const RadioItem ({
    super.key,
    required this.title,
    required this.isPlaying,
    required this.isMuted,
    required this.onPlayToggle,
    required this.onMuteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      height: height * 0.15,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          /// Background
          Positioned.fill(
            child: Transform.translate(
              offset: Offset(0, isPlaying ? 40 : 10),
              child: Image.asset(
                isPlaying
                    ? AppAssets.soundWavesMasked
                    : AppAssets.mosaqueMasked,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.only(top: height * 0.02),
              child: Text(
                title,
                style: AppStyles.bold20black,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(left: width * 0.1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: onPlayToggle,
                    icon: Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      size: 48,
                      color: AppColors.blackColor,
                    ),
                  ),
                  IconButton(
                    onPressed: onMuteToggle,
                    icon: Icon(
                      isMuted
                          ? Icons.volume_off
                          : Icons.volume_up,
                      size: 30,
                      color: AppColors.blackColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
