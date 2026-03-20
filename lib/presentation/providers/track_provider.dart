import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:songia/core/services/storage_service.dart';
import 'package:songia/models/track.dart';

final storageServiceProvider = Provider((ref) => StorageService());

final trackListProvider = StateNotifierProvider<TrackNotifier, List<Track>>((ref) {
  return TrackNotifier(ref.watch(storageServiceProvider));
});

class TrackNotifier extends StateNotifier<List<Track>> {
  final StorageService _storageService;

  TrackNotifier(this._storageService) : super([]);

  Future<void> importSongs() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
      allowMultiple: true,
    );

    if (result != null) {
      for (var file in result.files) {
        if (file.path != null) {
          final savedPath = await _storageService.saveSongLocally(file.path!);
          final track = Track(
            title: file.name,
            artist: "Unknown Artist",
            album: "Unknown Album",
            path: savedPath,
            durationMs: file.size, // Size as temporary duration placeholder
            addedAt: DateTime.now(),
          );
          state = [...state, track];
        }
      }
    }
  }
}
