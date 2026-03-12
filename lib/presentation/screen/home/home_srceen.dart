import 'package:flutter/material.dart';
import 'package:music_player/core/constants/app_colors.dart';
import 'package:music_player/core/constants/app_string.dart';
import 'package:music_player/presentation/screen/home/provider/media_provider.dart';
import 'package:music_player/presentation/screen/home/widget/player_controller.dart';
import 'package:music_player/presentation/screen/home/widget/song_list_item.dart';
import 'package:provider/provider.dart';

class HomeSrceen extends StatefulWidget {
  const HomeSrceen({super.key});

  @override
  State<HomeSrceen> createState() => _HomeSrceenState();
}

class _HomeSrceenState extends State<HomeSrceen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(title: Text(AppString.appName,
      style: TextStyle(color: AppColors.primary),
      ),
      backgroundColor: AppColors.surface,
      ),
      body: Column(
        children: [
          PlayerController(),
          Expanded(
            child: Consumer<MediaProvider>(
              builder: (context, provider, child) {
                final playlist= provider.playlist;
                return ListView.builder(
                  itemCount: playlist.length,
                    itemBuilder: (context, index){
                    final song=playlist[index];
                    final isSelected = index == provider.currentIndex;
                    return SongListItem(
                        song: song,
                        index: index,
                        isPlaying: provider.isPlaying,
                        isSelected: isSelected,
                        onTop: (){
                          provider.playSongAtIndex(index);
                        });
                    }
                );
              }
            ),
          )
        ],
      ),
    );
  }
}
