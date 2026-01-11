import 'package:flutter/material.dart';
import 'package:islami/models/quran_recources.dart';
import 'package:islami/widgets/radio_item.dart';
import 'package:islami/widgets/tabButton.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  bool isRadioSelected = true;

  int? playingIndex;        
  bool isCurrentMuted = false; 

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final list = isRadioSelected
        ? QuranRecources.radioNames
        : QuranRecources.recruiterNames;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        children: [
          /// 🔘 Tabs
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TabButton(
                    title: "Radio",
                    isSelected: isRadioSelected,
                    onTap: () {
                      setState(() {
                        isRadioSelected = true;
                        playingIndex = null;
                        isCurrentMuted = false;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: TabButton(
                    title: "Reciters",
                    isSelected: !isRadioSelected,
                    onTap: () {
                      setState(() {
                        isRadioSelected = false;
                        playingIndex = null;
                        isCurrentMuted = false;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.04),
          Expanded(
            child: ListView.separated(
              itemCount: list.length,
              separatorBuilder: (_, __) =>
                  SizedBox(height: height * 0.04),
              itemBuilder: (context, index) {
                final isThisPlaying = playingIndex == index;
                return RadioItem(
                  title: list[index],
                  isPlaying: isThisPlaying,
                  isMuted: isThisPlaying ? isCurrentMuted : false,
                  onPlayToggle: () {
                    setState(() {
                      if (isThisPlaying) {
                        playingIndex = null;
                        isCurrentMuted = false;
                      } else {
                        playingIndex = index;
                        isCurrentMuted = false; 
                      }
                    });
                  },
                  onMuteToggle: () {
                    if (isThisPlaying) {
                      setState(() {
                        isCurrentMuted = !isCurrentMuted;
                      });
                    }
                  },
                );
              },
            ),
          ),

          SizedBox(height: height * 0.04),
        ],
      ),
    );
  }
}