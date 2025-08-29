import 'dart:convert';

import 'package:aniverse/config/app_config.dart';
import 'package:aniverse/models/anime.dart';
import 'package:aniverse/models/anime_info.dart';
import 'package:http/http.dart' as http;

Future<Iterable<Anime>> getAnimeBySearchApi({
  required String query,
  required int limit,
}) async {
  final baseUrl = 'https://api.myanimelist.net/v2/anime/ranking?ranking_type=$query&limit=10';

  final response = await http.get(Uri.parse(baseUrl), headers: {
    'X-MAL-CLIENT-ID': clientId,
  });
  if (response.statusCode == 200) {
    final Map<String, dynamic> data = jsonDecode(response.body);
    AnimeInfo animeInfo = AnimeInfo.fromJson(data);
    Iterable<Anime> animes = animeInfo.animes;

    return animes;
  } else {
    print("Error: ${response.statusCode}");
    print("Body: ${response.body}");
    throw Exception("Failed to get data!");
  }
}
