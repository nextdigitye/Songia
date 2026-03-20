import 'package:isar/isar.dart';

part 'track.g.dart';

@collection
class Track {
  Id id = Isar.autoIncrement;

  late String title;
  late String artist;
  late String album;
  late String path; // Local file path
  late int durationMs;
  
  @Index(type: IndexType.value)
  late DateTime addedAt;
  
  bool isFavorite = false;

  Track({
    required this.title,
    required this.artist,
    required this.album,
    required this.path,
    required this.durationMs,
    required this.addedAt,
    this.isFavorite = false,
  });
}

@collection
class Playlist {
  Id id = Isar.autoIncrement;

  late String name;
  late List<int> trackIds; // List of Track IDs

  Playlist({
    required this.name,
    required this.trackIds,
  });
}
