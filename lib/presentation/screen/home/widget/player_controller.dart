import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:music_player/core/constants/app_colors.dart';
import 'package:music_player/presentation/screen/home/provider/media_provider.dart';
import 'package:provider/provider.dart';

class PlayerController extends StatelessWidget {
  const PlayerController({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MediaProvider>(
      builder: (context, provider, child) {
        final currentSong=provider.currentSong;
        if(currentSong == null){
          return SizedBox.shrink();
        }
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Text(currentSong.title,
              style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                overflow: TextOverflow.fade,
              ),
              Text(currentSong.artist,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                textAlign: TextAlign.center,
                overflow: TextOverflow.fade,
              ),
              SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTickMarkColor: AppColors.accent,
                    inactiveTickMarkColor: AppColors.textSecondary.withValues(alpha: 0.2),

                    thumbColor: AppColors.accent,
                    trackHeight: 4.0,
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6.0),
                    overlayShape: RoundSliderOverlayShape(overlayRadius: 14),
                  ),
                  child: Slider(
                      value: provider.position.inMilliseconds.toDouble().clamp(0.0,
                          provider.duration.inMilliseconds.toDouble()>0 ? provider.duration.inMilliseconds.toDouble(): 1.0,),
                      onChanged: (value){
                        provider.seek(Duration(milliseconds: value.toInt()));
                      },
                    min: 0.0,
                    max: provider.duration.inMilliseconds.toDouble()>0
                    ?provider.duration.inMilliseconds.toDouble():1.0,
                  ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Text(_formationDuration(provider.position),
                  style: TextStyle(color: AppColors.textSecondary,fontSize: 12),
                  ),
                    Text(_formationDuration(provider.duration),
                      style: TextStyle(color: AppColors.textSecondary,fontSize: 12),
                    )
                ],),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(onPressed: ()=> provider.playPrevious(), icon: Icon(Icons.skip_previous,
                  size: 50,color: AppColors.textPrimary,
                  ),),

                  SizedBox(width: 24,),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(onPressed: ()=> provider.playPause(), icon: Icon(provider.isPlaying? Icons.pause : Icons.play_arrow,
                      size: 50,color: AppColors.textPrimary,
                    ),),
                  ),
                  SizedBox(width: 24,),

                  IconButton(onPressed: ()=> provider.playNext(), icon: Icon(Icons.skip_next,
                    size: 50,color: AppColors.textPrimary,
                  ),),
                ],
              )
            ],
          ),
        );
      }
    );
  }
}
String _formationDuration(Duration duration){
  String towDigits(int n)=>n.toString().padLeft(2,'0');
  final minutes=towDigits(duration.inMinutes.remainder(60));
  final seconds=towDigits(duration.inSeconds.remainder(60));
  return '$minutes: $seconds';
}
