import 'package:aniverse/common/styles/paddings.dart';
import 'package:aniverse/screens/widgets/top_animes_widget.dart';
import 'package:aniverse/views/featured_animes.dart';
import 'package:flutter/material.dart';

class AnimesScreen extends StatefulWidget {
  const AnimesScreen({super.key});

  @override
  State<AnimesScreen> createState() => _AnimesScreenState();
}

class _AnimesScreenState extends State<AnimesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text('AniVerse', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)), actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search),
        )
      ]),
      body: const SingleChildScrollView(
          child: Column(children: [
        SizedBox(
          height: 320,
          child: Padding(
            padding: EdgeInsets.all(12),
            child: TopAnimesList(),
          ),
        ),
        Padding(
          padding: Paddings.noBottomPadding,
          child: Column(
            children: [
              SizedBox(
                height: 350,
                child: FeaturedAnimes(
                  label: 'Top Airing',
                  rankingType: 'all',
                ),
              ),
              SizedBox(
                height: 350,
                child: FeaturedAnimes(
                  label: 'Top Popular',
                  rankingType: 'bypopularity',
                ),
              ),
              SizedBox(
                height: 350,
                child: FeaturedAnimes(
                  label: 'Top Movie',
                  rankingType: 'movie',
                ),
              ),
              SizedBox(
                height: 350,
                child: FeaturedAnimes(
                  label: 'Top Favorite',
                  rankingType: 'favorite',
                ),
              ),
              SizedBox(
                height: 350,
                child: FeaturedAnimes(
                  label: 'Most Anticipated',
                  rankingType: 'upcoming',
                ),
              ),
            ],
          ),
        ),
      ])),
    );
  }
}
