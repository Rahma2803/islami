import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:islami/widgets/hadeth_item.dart';


class HadethTab extends StatelessWidget {
  const HadethTab({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return CarouselSlider(
        options: CarouselOptions(
          height: height * 0.66,
          enableInfiniteScroll: true,
          enlargeCenterPage : true,
          viewportFraction: 0.5, 
          
        ),
        items: List.generate(50, (index) => index + 1).map((index) {
          return Builder(
            builder: (context) {
              return HadethItem(index: index);
            },
          );
        }).toList(),
      );
  }
}