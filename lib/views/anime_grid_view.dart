import 'package:aniverse/api/get_anime_by_ranking_type.dart';
import 'package:aniverse/constants/app_colors.dart';
import 'package:aniverse/core/screens/error_screen.dart';
import 'package:aniverse/models/anime_category.dart';
import 'package:aniverse/views/animes_grid_list.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class AnimeGridView extends StatelessWidget {
  const AnimeGridView({super.key, required this.category});

  final AnimeCategory category;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getAnimeByRankingTypeApi(rankingType: category.rankingType, limit: 100),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: Center(
              child: LoadingAnimationWidget.discreteCircle(color: AppColors.darkBlack, size: 50),
            ),
          );
        }

        if (snapshot.data != null) {
          final animes = snapshot.data;

          return AnimesGridList(
            title: category.title,
            animes: animes!,
          );
        }

        return ErrorScreen(error: snapshot.error.toString());
      },
    );
  }
}
