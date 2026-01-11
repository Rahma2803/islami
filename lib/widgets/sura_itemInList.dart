import 'package:flutter/material.dart';
import 'package:islami/models/quran_recources.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_styles.dart';

class SuraItem extends StatelessWidget {
  final int index;
  const SuraItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Row(
      spacing: width*0.06,
      children: [
         Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(AppAssets.numFrame),
            Text("${index+1}", style: AppStyles.bold16white,)
          ],
         ),
         Expanded(
           child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(QuranRecources.englishQuranSurahs[index], style: AppStyles.bold16white,),
                 Text("${QuranRecources.AyaNumber[index]} Verses", style: AppStyles.bold16white,)
              ],
           ),
         ),
         Text(QuranRecources.englishQuranSurahs[index], style: AppStyles.bold16white,),
      ],
    );
  }
}