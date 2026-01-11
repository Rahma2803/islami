import 'package:flutter/material.dart';
import 'package:islami/Tabs/hadeth_tab.dart';
import 'package:islami/Tabs/quran_tab.dart';
import 'package:islami/Tabs/radio_tab.dart';
import 'package:islami/Tabs/sebha_tab.dart';
import 'package:islami/Tabs/time_tab.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_colors.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex=0;
  List<String> backGrounds = [
     AppAssets.quranBg,
     AppAssets.hadethBg,
     AppAssets.sebhaBg,
     AppAssets.radioBg,
     AppAssets.timeBg
  ];
  List<Widget> tabs = [QuranTab(),HadethTab(),SebhaTab(),RadioTab(),TimeTab()];

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        Image.asset(backGrounds[selectedIndex],
        width: double.infinity,
        height: double.infinity,
        fit:  BoxFit.fill,
        ),
        Scaffold(
          body: SizedBox(
            width: double.infinity,
            child: Column(
              spacing: height*0.01,
              //crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                  Image.asset(AppAssets.logo),
                  Expanded(
                    child: IndexedStack(index: selectedIndex,children: tabs,),
                  )
              ],
            ),
          ),
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: AppColors.primaryColor
            ),
            child: BottomNavigationBar(
              currentIndex: selectedIndex,
              onTap: (value) {
                selectedIndex = value;
                setState(() {});
              },
              items: [
                  BuildBottomNavBarItem(iconName: AppAssets.icQuran, label: "Quran", index: 0),
                  BuildBottomNavBarItem(iconName: AppAssets.icHadeth, label: "Hadeth", index: 1),
                  BuildBottomNavBarItem(iconName: AppAssets.icSebha, label: "Sebha", index: 2),
                  BuildBottomNavBarItem(iconName: AppAssets.icRadio, label: "Radio", index: 3),
                  BuildBottomNavBarItem(iconName: AppAssets.icTime, label: "Time", index: 4),
              ],
            ),
          ),
        )
      ],
    );
  }

  BottomNavigationBarItem BuildBottomNavBarItem({required String iconName, required String label, required int index}) {
    return BottomNavigationBarItem(
             icon : selectedIndex == index ? 
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20,vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.blackBgColor,
                      borderRadius: BorderRadius.circular(66)
                    ),
                    child: ImageIcon(AssetImage(iconName))
                  ) : ImageIcon(AssetImage(iconName)),
                  label: label,
                );
  }
}