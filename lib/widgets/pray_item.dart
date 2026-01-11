import 'package:flutter/material.dart';
import 'package:islami/models/prayTimes.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_styles.dart';

class PrayItem extends StatelessWidget {
  final Praytime praytime;

  const PrayItem({
    super.key,
    required this.praytime,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      width: width * (86 / 430),
      height: height * (106 / 932),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.blackColor,
            AppColors.brownColor,
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(praytime.name, style: AppStyles.bold14white),
          Text(praytime.time, style: AppStyles.bold24white),
          Text(praytime.part, style: AppStyles.bold14white),
        ],
      ),
    );
  }
}
