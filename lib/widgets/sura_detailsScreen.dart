import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/models/quran_recources.dart';
import 'package:islami/provider/most_recent_provider.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_styles.dart';
import 'package:islami/widgets/list_vs_text_buttons.dart';
import 'package:islami/widgets/sure_contentInList.dart';
import 'package:provider/provider.dart';

class SuraDetails extends StatefulWidget {

  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  late MostRecentProvider provider;

  Future<void> loadSura(int index) async {
    String SuraContent = await rootBundle.loadString("lib/assets/Suras/${index+1}.txt");
    verses = SuraContent.split("\n");
    final arabicRegex = RegExp(r'[\u0600-\u06FF]');
    verses.removeWhere((item) => !arabicRegex.hasMatch(item));
    await Future.delayed(Duration(seconds: 1));
    for(int i=0; i<verses.length; i++){
      sura+=" [${i+1}] ${verses[i].replaceAll('\n', ' ').replaceAll('\r', ' ').trim()}";
    }
    setState((){});
    }
    @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    provider.getLastSuraIndex();
  }

  List<String> verses = [];
  String sura = "";
  int selectedVerseIndex = -1;
  bool isListView = true;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    int index = ModalRoute.of(context)?.settings.arguments as int;
    provider = Provider.of<MostRecentProvider>(context);
    if(verses.isEmpty){
      loadSura(index);
    }
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        title: Text(QuranRecources.englishQuranSurahs[index],style: AppStyles.bold24Primary,),
          actions: [
                ToggleIconButton(
                  icon: Icons.view_list,
                  isSelected: isListView,
                  onTap: () {
                    setState(() {
                      isListView = true;
                    });
                  },
                ),
                ToggleIconButton(
                  icon: Icons.text_fields,
                  isSelected: !isListView,
                  onTap: () {
                    setState(() {
                      isListView = false;
                    });
                  },
                ),
                SizedBox(width: 20,)
        ],
      ),
      body: Container(
            width: double.infinity,
            padding: EdgeInsets.only(top: height*0.02, bottom: height*0.13),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssets.suraBG),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  QuranRecources.arabicAuranSuras[index],
                  style: AppStyles.bold24Primary,
                ),
                SizedBox(height: height * 0.04),
                Expanded(
                    child: verses.isEmpty
                        ? Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          )
                        : isListView
                            ? ListView.separated(
                                padding: EdgeInsets.only(top: height * 0.02),
                                itemBuilder: (context, i) {
                                  return SuraContent(
                                    content: verses[i],
                                    index: i,
                                    isSelected: selectedVerseIndex == i,
                                    onTap: () {
                                      setState(() {
                                        selectedVerseIndex = i;
                                      });
                                    },
                                  );
                                },
                                separatorBuilder: (context, i) =>
                                    SizedBox(height: height * 0.02),
                                itemCount: verses.length,
                              )
                            : SingleChildScrollView(
                                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                                child: Text(
                                  sura,
                                  textAlign: TextAlign.center,
                                  textDirection: TextDirection.rtl,
                                  style: AppStyles.bold20Primary.copyWith(height: 3),
                                ),
                              ),
                  ),
              ],
            ),
),
    );
  }
}