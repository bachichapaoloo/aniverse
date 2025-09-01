import 'package:aniverse/common/styles/paddings.dart';
import 'package:aniverse/models/anime.dart';
import 'package:aniverse/screens/widgets/anime_list_tile.dart';
import 'package:flutter/material.dart';

class RankedAnimesListView extends StatelessWidget {
  const RankedAnimesListView({super.key, required this.animes});

  final List<Anime> animes;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Paddings.defaultPadding,
      child: ListView.builder(
        itemCount: animes.length,
        itemBuilder: (BuildContext context, int index) {
          final anime = animes.elementAt(index);

          return AnimeListTile(anime: anime);
        },
      ),
    );
  }
}
