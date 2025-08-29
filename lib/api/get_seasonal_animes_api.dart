import 'dart:convert';

import 'package:aniverse/common/utils/utils.dart';
import 'package:aniverse/config/app_config.dart';
import 'package:aniverse/models/anime.dart';
import 'package:aniverse/models/anime_info.dart';
import 'package:http/http.dart' as http;

Future<Iterable<Anime>> getSeasonalAnimesApi({
  required int limit,
}) async {
  final year = DateTime.now().year;
  final season = getCurrentSeason();
  final baseUrl = 'https://api.myanimelist.net/v2/anime/ranking/season/$year/$season?limit=$limit';

  final response = await http.get(Uri.parse(baseUrl), headers: {
    'X-MAL-CLIENT-ID': clientId,
  });
  if (response.statusCode == 200) {
    final Map<String, dynamic> data = jsonDecode(response.body);
    final seasonalAnime = AnimeInfo.fromJson(data);

    return seasonalAnime.animes;
  } else {
    print("Error: ${response.statusCode}");
    print("Body: ${response.body}");
    throw Exception("Failed to get data!");
  }
}
