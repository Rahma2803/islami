import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/models/hadeth.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_styles.dart';

class HadethItem extends StatefulWidget {
  final int index;
  const HadethItem({super.key, required this.index});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  
  Hadeth? hadeth;
    @override
    void initState(){
      super.initState();
      loadHadeth();
    }
    String cleanContent(String text) {
        return text
            .split('\n')                
            .map((line) => line.trim())  
            .where((line) => line.isNotEmpty) 
            .join('\n\n');               
    }
   Future<void> loadHadeth() async {
    String HadethContent = await rootBundle.loadString("lib/assets/Hadeeth/h${widget.index+1}.txt");
    int splitIndex = HadethContent.indexOf("\n");
    String title = HadethContent.substring(0,splitIndex);
    String content = HadethContent.substring(splitIndex);
    content = cleanContent(content);
    hadeth=Hadeth(title: title, content: content);
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Container(
      //padding: EdgeInsets.symmetric(horizontal: 1),
      decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.hadethCard),
            fit:BoxFit.fill
          )
        ),
      child: hadeth==null ? 
        Center(
          child: CircularProgressIndicator(color: AppColors.blackColor,),
        )
       : Padding(
         padding: EdgeInsets.symmetric(horizontal: width*0.04, vertical: height*0.06),
         child: Column(
          children: [
            //SizedBox(height: height*0.06,),
            Text(hadeth?.title??"", style: AppStyles.bold24black,),
            Expanded(
              child: SingleChildScrollView(
                  child: Text(hadeth?.content??"", textAlign: TextAlign.center,style: AppStyles.bold16black,)
              ),
            ),
            //SizedBox(height: height*0.04,),
          ],
               ),
       ),
    );
  }
}