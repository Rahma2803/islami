import 'package:flutter/material.dart';
import 'package:islami/models/tasbeeh.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_styles.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> with SingleTickerProviderStateMixin,AutomaticKeepAliveClientMixin  {

  late AnimationController _controller;
  int index = 0;
  late int remaining;

  @override
  bool get wantKeepAlive => true;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    remaining = tasbeehList.first.count;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() {
    setState(() {
      _controller.value += 1 / tasbeehList[index].count;
      remaining--;
      if (remaining == 0) {
        index = (index + 1) % tasbeehList.length;
        remaining = tasbeehList[index].count;
        _controller.value = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    super.build(context);
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Text(tasbeehList[index].description,style: AppStyles.bold30white,textAlign: TextAlign.center,),
          Expanded(
            child: GestureDetector(
              onTap: _onTap,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _controller,
                    child: Image.asset(AppAssets.sebhaItem),
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _controller.value * 2 * 3.1416,
                        child: child,
                      );
                    },
                  ),
      
                  Positioned(
                    top: height * 0.30,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        Text(tasbeehList[index].content,style: AppStyles.bold30white,textAlign: TextAlign.center,),
                        SizedBox(height: height * 0.02),
                        Text(remaining.toString(),style: AppStyles.bold30white,),
                      
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
