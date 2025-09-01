import 'package:aniverse/api/get_anime_by_ranking_type.dart';
import 'package:aniverse/constants/app_colors.dart';
import 'package:aniverse/core/screens/error_screen.dart';
import 'package:aniverse/core/widgets/loader.dart';
import 'package:aniverse/screens/view_all_animes_screen.dart';
import 'package:aniverse/screens/widgets/anime_tile.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class FeaturedAnimes extends StatelessWidget {
  const FeaturedAnimes({
    super.key,
    required this.rankingType,
    required this.label,
  });

  final String rankingType;
  final String label;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: getAnimeByRankingTypeApi(rankingType: rankingType, limit: 10),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(
                child: LoadingAnimationWidget.discreteCircle(color: AppColors.darkBlack, size: 50),
              ),
            );
          }

          if (snapshot.data != null) {
            final animes = snapshot.data!;

            return Column(
              children: [
                SizedBox(
                  height: 50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(label, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => ViewAllAnimesScreen(rankingType: rankingType, label: label),
                            ),
                          );
                        },
                        child: const Text('See All'),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 300,
                  child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final anime = animes.elementAt(index);

                        return AnimeTile(
                          anime: anime.node,
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(width: 10);
                      },
                      itemCount: animes.length),
                )
              ],
            );
          }

          return ErrorScreen(error: snapshot.error.toString());
        });
  }
}
