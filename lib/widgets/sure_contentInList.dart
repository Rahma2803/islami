import 'package:flutter/material.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_styles.dart';

class SuraContent extends StatelessWidget {
  final String content;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;

  const SuraContent({
    super.key,
    required this.content,
    required this.index,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
     double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width*0.05),
        padding: EdgeInsets.symmetric(horizontal: width*0.02, vertical: height*0.03),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor
              : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
             color: AppColors.primaryColor,
             width: 1,
          )
        ),
        child: Text(
          "$content [${index+1}]",
          textDirection: TextDirection.rtl, textAlign: TextAlign.center,
          style: isSelected
                ? AppStyles.bold20black
                : AppStyles.bold20Primary,
        ),
      ),
    );
  }
}