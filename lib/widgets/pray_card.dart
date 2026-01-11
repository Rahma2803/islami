import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami/models/prayTimes.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_styles.dart';
import 'package:islami/widgets/pray_item.dart';

class PrayCard extends StatelessWidget {
  const PrayCard({
    super.key,
    required this.height,
    required this.width,
  });

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration:BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: DecorationImage(image: AssetImage(AppAssets.praysBox,), fit: BoxFit.cover)
      ),
      height: height * (370/932),
      child: Column(
        children: [
          SizedBox(height: height * 0.002),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "16 Jul,\n2024",
                    textAlign: TextAlign.left,
                    style: AppStyles.bold16white,
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        "Pray Time",
                        style: AppStyles.bold20black.copyWith(
                          color: Colors.black45,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Tuesday",
                        style: AppStyles.bold20black,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Text(
                    "09 Muh,\n1446",
                    textAlign: TextAlign.right,
                    style: AppStyles.bold16white,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.03),
          CarouselSlider(
            options: CarouselOptions(
              height: height * 0.18,
              enlargeCenterPage: true,
              viewportFraction: 0.25,
              enableInfiniteScroll: true,
            ),
            items: prayTimes.map((praytime) {
              return PrayItem(praytime: praytime);
            }).toList(),
          ),
          SizedBox(height: height*0.035,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: Text(
                      "Next Pray - 02:32",
                      style: AppStyles.bold16black,
                    ),
                  ),
                ),
                const Icon(
                  Icons.volume_off,
                  color: AppColors.blackColor,
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.012),
          
        ],
      ),
    );
  }
}