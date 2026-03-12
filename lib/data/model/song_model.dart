import 'package:music_player/domain/entites/song.dart';

class SongModel extends Song {
 const SongModel({
    required super.title,
    required super.artist,
    required super.url,
    required super.durationSeconds,
  });

  static List<Song> getSampleSong() {
    return const[
      SongModel(
        title: 'Lofi Study',
        artist: 'FASSounds',
        url: 'https://cdn.pixabay.com/download/audio/2022/05/27/audio_1808fbf07a.mp3',
        durationSeconds: 146,
      ),
      SongModel(
        title: 'Good Night',
        artist:'FASSounds',
        url:'https://cdn.pixabay.com/download/audio/2022/10/14/audio_9939f792cb.mp3',
        durationSeconds: 147,
        ),
      SongModel(
        title: 'Cinematic Time Lapse',
        artist:'Lexin_Music',
        url:'https://cdn.pixabay.com/download/audio/2022/08/02/audio_884fe92c21.mp3',
        durationSeconds: 135,
      ),


      // SongModel(
      //   title: 'Relaxing Music',
      //   artist: 'Lesfm',
      //   url: 'https://cdn.pixabay.com/download/audio/2022/10/25/audio_946b5f6534.mp3',
      //   durationSecondes: 158,
      // ),
      // SongModel(
      //   title: 'Ambient Piano',
      //   artist: 'Lesfm',
      //   url: 'https://cdn.pixabay.com/download/audio/2022/01/18/audio_d0c6ff1c23.mp3',
      //   durationSecondes: 132,
      // ),
      // SongModel(
      //   title: 'Jazz Lofi',
      //   artist: 'FASSounds',
      //   url: 'https://cdn.pixabay.com/download/audio/2022/08/23/audio_d16737dc28.mp3',
      //   durationSecondes: 120,
      // ),
      // SongModel(
      //   title: 'Chill Vibes',
      //   artist: 'Lexin_Music',
      //   url: 'https://cdn.pixabay.com/download/audio/2022/03/15/audio_8cb749d63b.mp3',
      //   durationSecondes: 140,
      // ),
      // SongModel(
      //   title: 'Morning Coffee',
      //   artist: 'FASSounds',
      //   url: 'https://cdn.pixabay.com/download/audio/2022/11/22/audio_febc508520.mp3',
      //   durationSecondes: 155,
      // ),
    ];
  }
}
