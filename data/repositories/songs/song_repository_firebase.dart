import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../model/songs/song.dart';
import '../../dtos/song_dto.dart';
import 'song_repository.dart';

class SongRepositoryFirebase extends SongRepository {
  static const String host = 'week-8-practice-afdd8-default-rtdb.asia-southeast1.firebasedatabase.app';
  Uri buildUri(String path) {
    return Uri.https(host, path);
  }

  @override
  Future<List<Song>> fetchSongs() async {
    final http.Response response = await http.get(buildUri('/songs.json'));

    if (response.statusCode == 200) {
      final dynamic decoded = json.decode(response.body);

      if (decoded == null) return [];

      final Map<String, dynamic> songJson = decoded as Map<String, dynamic>;

      return songJson.entries.map((entry) {
        return SongDto.fromJson(
          entry.key,
          entry.value as Map<String, dynamic>,
        );
      }).toList();
    } else {
      throw Exception('Failed to load songs');
    }
  }

  @override
  Future<Song?> fetchSongById(String id) async {
    final http.Response response = await http.get(buildUri('/songs/$id.json'));

    if (response.statusCode == 200) {
      final dynamic data = json.decode(response.body);

      if (data == null) return null;

      return SongDto.fromJson(
        id,
        data as Map<String, dynamic>,
      );
    } else {
      throw Exception('Failed to load song');
    }
  }
}
