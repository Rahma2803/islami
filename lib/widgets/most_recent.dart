import 'package:flutter/material.dart';
import 'package:islami/models/quran_recources.dart';
import 'package:islami/provider/most_recent_provider.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_styles.dart';
import 'package:islami/utiles/shared_prefs.dart';
import 'package:provider/provider.dart';

class MostRecent extends StatefulWidget {
  const MostRecent({super.key});

  @override
  State<MostRecent> createState() => _MostRecentState();
}

class _MostRecentState extends State<MostRecent> {
  late MostRecentProvider provider;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
        provider.getLastSuraIndex();
    });
    
  }
  
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    provider = Provider.of<MostRecentProvider>(context);
    return   Visibility(
      visible: provider.mostRecentList.isNotEmpty,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: height*0.02,
        children: [
            Text("Most Recently", style: AppStyles.bold16white,),
            SizedBox(
              height: height*0.18,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                   itemBuilder: (context,index){
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: width*0.04, vertical: height*0.01),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.primaryColor
                      ),
                      child: Row(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(QuranRecources.englishQuranSurahs[provider.mostRecentList[index]],style: AppStyles.bold16black,),
                              Text(QuranRecources.arabicAuranSuras[provider.mostRecentList[index]],style: AppStyles.bold16black,),
                              Text("${QuranRecources.AyaNumber[provider.mostRecentList[index]]} Verses",style: AppStyles.bold16black,),
                            ],
                          ),
                          Image.asset(AppAssets.mostRecent),
                        ],
                      ),
                    );
                   },
                   itemCount: provider.mostRecentList.length,
                   separatorBuilder: (constext,index){
                    return SizedBox(width: width*0.04,);
                   },
              ),
            )
      ],),
    ) ;
  }
}