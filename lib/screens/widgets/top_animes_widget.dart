import 'package:aniverse/api/get_anime_by_ranking_type.dart';
import 'package:aniverse/core/screens/error_screen.dart';
import 'package:aniverse/screens/widgets/top_animes_image_slider.dart';
import 'package:flutter/material.dart';

class TopAnimesList extends StatelessWidget {
  const TopAnimesList({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: getAnimeByRankingTypeApi(rankingType: 'all', limit: 4),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data != null) {
            final animes = snapshot.data!.toList();
            return TopAnimesImageSlider(animes: animes);
          }

          return ErrorScreen(error: snapshot.error.toString());
        });
  }
}
