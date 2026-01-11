import 'package:flutter/material.dart';
import 'package:islami/models/quran_recources.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_routes.dart';
import 'package:islami/utiles/app_styles.dart';
import 'package:islami/utiles/shared_prefs.dart';
import 'package:islami/widgets/most_recent.dart';
import 'package:islami/widgets/sura_itemInList.dart';
import 'package:shared_preferences/shared_preferences.dart';


class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filterList = List.generate(114,(index)=> index);

  void searchByNew(String newSura){
     List<int> searchResults = [];
     for(int i=0; i<QuranRecources.englishQuranSurahs.length; i++){
      if(QuranRecources.englishQuranSurahs[i].toLowerCase().contains(newSura.toLowerCase())){
        searchResults.add(i);
      }
     }
     for(int i=0; i<QuranRecources.arabicAuranSuras.length; i++){
      if(QuranRecources.arabicAuranSuras[i].toLowerCase().contains(newSura.toLowerCase())){
        searchResults.add(i);
      }
     }
     filterList=searchResults;
     setState(() {
       
     });
    
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal : width*0.03),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: height*0.02,
        children: [
          TextField(
            onChanged: (value) {
              searchByNew(value);
            },
            style: AppStyles.bold16white,
            cursorColor: AppColors.primaryColor,
            decoration: InputDecoration(
              enabledBorder: searchBorder(),
              focusedBorder: searchBorder(),
              prefixIcon: Image.asset(AppAssets.searchIcon),
              hintText: "Sura Name",
              hintStyle: Theme.of(context).textTheme.headlineMedium
            ),
          ),
          MostRecent(),
          Text("Suars List", style: AppStyles.bold16white,),
          Expanded(
            child: filterList.isEmpty ? 
            Center(child: Text("No Sura Item Found", style: AppStyles.bold16white,),)
            : ListView.separated(
              itemBuilder: (context,index){
                 return GestureDetector(
                  onTap: () {
                      saveLastSuraIndex(filterList[index]);
                      Navigator.of(context).pushNamed(AppRoutes.SuraDetailsRouteName, arguments: filterList[index]);
                  },
                  child: SuraItem(index: filterList[index],)
                );
              }, 
              separatorBuilder: (context,index){
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: height*0.02),
                  child: Divider(
                    color: AppColors.whiteColor,
                    thickness: 2,
                    indent: width*0.06,
                    endIndent: width*0.06,
                  ),
                );
              }, 
              itemCount: filterList.length
            ),
          )
        ],
      ),
    );
  }

  OutlineInputBorder searchBorder() {
    return OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: AppColors.primaryColor,
              width: 2
            )
          );
  }
}

