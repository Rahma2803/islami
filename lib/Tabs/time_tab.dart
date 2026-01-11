
import 'package:flutter/material.dart';
import 'package:islami/models/azkar.dart';
import 'package:islami/utiles/app_styles.dart';
import 'package:islami/widgets/azkar_item.dart';
import 'package:islami/widgets/pray_card.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height*0.02),
      child: Column(
        spacing: height*0.02,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         PrayCard(height: height, width: width),
         Text("Azkar",style: AppStyles.bold16white),
         Expanded(
           child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75, 
              ),
              itemCount: azkars.length,
              itemBuilder: (context, index) {
                return AzkarItem(item: azkars[index]);
              },
            ),
         )
        ],
      ),
    );
  }
}



/*






/////////
Container(
                width: double.infinity,
                height: height*(301/932),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.praysBox),
                    fit: BoxFit.contain,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text("16 Jul,\n2024",textAlign: TextAlign.left,style: AppStyles.bold16white,),
                        Column(
                          children: [
                            Text("Pray Time",textAlign: TextAlign.right,style: AppStyles.bold20black.copyWith(color: AppColors.blackBgColor),),
                            Text("TuesDay",textAlign: TextAlign.right,style: AppStyles.bold20black,)
                          ],
                        ),
                        Text("09 Muh,\n1446",textAlign: TextAlign.right,style: AppStyles.bold16white,)

                      ],
                    )
                  ],
                ),
            )*/