import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:music_player/data/model/song_model.dart';

import '../../../../domain/entites/song.dart';

class MediaProvider extends ChangeNotifier{

final AudioPlayer _audioPlayer = AudioPlayer();
final List<Song> _playlist=SongModel.getSampleSong();

int _currentIndex=0;
bool _isPlaying=false;
Duration _position=Duration.zero;
Duration _duration=Duration.zero;

List<Song> get playlist=>_playlist;
Song? get currentSong => _playlist.isNotEmpty? _playlist[_currentIndex]: null;

bool get isPlaying=> _isPlaying;
Duration get duration=> _duration;
Duration get position=> _position;
int get currentIndex=> _currentIndex;

MediaProvider(){
  _initAudioPlayer();
}
void _initAudioPlayer(){
  _audioPlayer.onDurationChanged.listen((newDuration){
    _duration=newDuration;
    notifyListeners();
  });
  _audioPlayer.onPositionChanged.listen((newPosition){
    _position= newPosition;
    notifyListeners();
    });

  _audioPlayer.onPlayerStateChanged.listen((state){
    _isPlaying= state == PlayerState.playing;
    notifyListeners();
  });

  _audioPlayer.onPlayerComplete.listen((event){
    playNext();
  });
  if(_playlist.isNotEmpty){
    _setAudioSource();
  }
}
  Future<void> _setAudioSource()async{
    if(currentSong != null){
      final url= currentSong!.url;
      await _audioPlayer.setSourceUrl(url);
      _duration = Duration(seconds: currentSong!.durationSeconds);
      _position =Duration.zero;
      notifyListeners();
    }
  }

  Future<void> playPause()async{
    if(_isPlaying){
      await _audioPlayer.pause();
    }else{
      await _audioPlayer.play(UrlSource(currentSong!.url));
    }
  }
  Future<void> playSongAtIndex(int index)async {
    if(index >= 0 && index < _playlist.length){
      _currentIndex = index;
      await _setAudioSource();
      await _audioPlayer.play(UrlSource(currentSong!.url));
      notifyListeners();
    }
  }
  Future<void> _playCurrentSong()async{
    await _setAudioSource();
    await _audioPlayer.play(UrlSource(currentSong!.url));
    notifyListeners();
  }

  Future<void> playNext() async {
    _currentIndex=(_currentIndex+1)% _playlist.length;
    await _playCurrentSong();
  }

  Future<void> playPrevious() async {
    _currentIndex=(_currentIndex -1+ _playlist.length)% _playlist.length;
    await _playCurrentSong();
  }
  Future<void> seek(Duration position)async{
    await _audioPlayer.seek(position);
  }
}









// Future<void> _setAudioSource() async {
//   if (currentSong != null) {
//     final url = currentSong!.url;
//     await _audioPlayer.setSourceUrl(url);
//     // ✅ manual duration সরিয়ে দিলাম
//     _position = Duration.zero;
//     notifyListeners();
//   }
// }








// import 'package:flutter/material.dart';
// import 'package:audioplayers/audioplayers.dart';
// import 'package:music_player/data/model/song_model.dart';
// import '../../../../domain/entites/song.dart';
//
// class MediaProvider extends ChangeNotifier {
//
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   final List<Song> _playlist = SongModel.getSampleSong();
//
//   int _currentIndex = 0;
//   bool _isPlaying = false;
//   Duration _position = Duration.zero;
//   Duration _duration = Duration.zero;
//
//   List<Song> get playlist => _playlist;
//   Song? get currentSong => _playlist.isNotEmpty ? _playlist[_currentIndex] : null;
//   bool get isPlaying => _isPlaying;
//   Duration get duration => _duration;
//   Duration get position => _position;
//   int get currentIndex => _currentIndex;
//
//   MediaProvider() {
//     _initAudioPlayer();
//   }
//
//   void _initAudioPlayer() {
//     _audioPlayer.onDurationChanged.listen((newDuration) {
//       _duration = newDuration;
//       notifyListeners();
//     });
//
//     // ✅ custom duration অনুযায়ী next এ যাবে
//     _audioPlayer.onPositionChanged.listen((newPosition) {
//       _position = newPosition;
//
//       final customDuration = Duration(seconds: currentSong!.durationSeconds);
//       if (newPosition >= customDuration) {
//         _audioPlayer.stop();
//         playNext();
//       }
//
//       notifyListeners();
//     });
//
//     _audioPlayer.onPlayerStateChanged.listen((state) {
//       _isPlaying = state == PlayerState.playing;
//       notifyListeners();
//     });
//
//     // ✅ onPlayerComplete comment করা — custom duration handle করছে
//     // _audioPlayer.onPlayerComplete.listen((event) {
//     //   playNext();
//     // });
//
//     if (_playlist.isNotEmpty) {
//       _setAudioSource();
//     }
//   }
//
//   Future<void> _setAudioSource() async {
//     if (currentSong != null) {
//       await _audioPlayer.setSourceUrl(currentSong!.url);
//       _duration = Duration(seconds: currentSong!.durationSeconds); // ✅ UI তে সঠিক duration দেখাবে
//       _position = Duration.zero;
//       notifyListeners();
//     }
//   }
//
//   Future<void> playPause() async {
//     if (_isPlaying) {
//       await _audioPlayer.pause();
//     } else {
//       await _audioPlayer.play(UrlSource(currentSong!.url));
//     }
//   }
//
//   Future<void> playSongAtIndex(int index) async {
//     if (index >= 0 && index < _playlist.length) {
//       _currentIndex = index;
//       await _setAudioSource();
//       await _audioPlayer.play(UrlSource(currentSong!.url));
//       notifyListeners();
//     }
//   }
//
//   Future<void> _playCurrentSong() async {
//     await _setAudioSource();
//     await _audioPlayer.play(UrlSource(currentSong!.url));
//     notifyListeners();
//   }
//
//   Future<void> playNext() async {
//     _currentIndex = (_currentIndex + 1) % _playlist.length;
//     await _playCurrentSong();
//   }
//
//   Future<void> playPrevious() async {
//     _currentIndex = (_currentIndex - 1 + _playlist.length) % _playlist.length;
//     await _playCurrentSong();
//   }
//
//   Future<void> seek(Duration position) async {
//     await _audioPlayer.seek(position);
//   }
// }