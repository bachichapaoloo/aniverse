import 'package:aniverse/api/get_anime_details_api.dart';
import 'package:aniverse/common/extensions/extensions.dart';
import 'package:aniverse/common/styles/paddings.dart';
import 'package:aniverse/common/styles/text_styles.dart';
import 'package:aniverse/common/widgets/ios_back_button.dart';
import 'package:aniverse/common/widgets/network_image_view.dart';
import 'package:aniverse/common/widgets/read_more_text.dart';
import 'package:aniverse/core/screens/error_screen.dart';
import 'package:aniverse/core/widgets/loader.dart';
import 'package:aniverse/cubits/anime_language_cubit.dart';
import 'package:aniverse/models/anime_details.dart';
import 'package:aniverse/models/picture.dart';
import 'package:aniverse/screens/widgets/info_text.dart';
import 'package:aniverse/views/similar_animes_view.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnimeDetailsScreen extends StatelessWidget {
  const AnimeDetailsScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getAnimeByDetailsApi(
        id: id,
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Loader();
        }

        if (snapshot.data != null) {
          final anime = snapshot.data!;

          return Scaffold(
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAnimeImageWidget(
                    imageUrl: anime.mainPicture.large,
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 25, right: 20, left: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAnimeTitleWidget(
                              name: anime.title,
                              englishName: anime.alternativeTitles.en,
                            )
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        child: ReadMoreText(
                          longText: anime.synopsis,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAnimeInfoWidget(anime: anime),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      anime.background.isNotEmpty
                          ? Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12.0),
                              child: _buildAnimeBackgroundWidget(background: anime.background),
                            )
                          : const SizedBox.shrink(),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            _buildImageGalleryWidget(images: anime.pictures),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: SimilarAnimesView(
                          animes: anime.relatedAnime.map((relatedAnime) => relatedAnime.node).toList(),
                          label: 'Related Animes',
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: SimilarAnimesView(
                          animes: anime.recommendations.map((animeRec) => animeRec.node).toList(),
                          label: 'Recommendations',
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        }

        return ErrorScreen(error: snapshot.error.toString());
      },
    );
  }

  _buildAnimeImageWidget({
    required String imageUrl,
  }) =>
      Stack(
        children: [
          CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            height: 400,
            width: double.infinity,
          ),
          Positioned(
            top: 30,
            left: 20,
            child: Builder(
              builder: (context) {
                return IosBackButton(
                  onPressed: Navigator.of(context).pop,
                );
              },
            ),
          )
        ],
      );

  _buildAnimeTitleWidget({
    required String englishName,
    required String name,
  }) =>
      BlocBuilder<AnimeLanguageCubit, bool>(
        builder: (context, state) {
          bool isEnglish = state;
          return Builder(
            builder: (context) {
              return Text(
                isEnglish ? englishName : name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).primaryColor,
                ),
              );
            },
          );
        },
      );

  _buildAnimeInfoWidget({required AnimeDetails anime}) {
    String studios = anime.studios.map((studio) => studio.name).join(', ');
    String genres = anime.genres.map((genre) => genre.name).join(', ');
    String otherNames = anime.alternativeTitles.synonyms.map((title) => title).join(', ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InfoText(label: 'Genres: ', info: genres),
        InfoText(label: 'Start Date: ', info: anime.startDate),
        InfoText(label: 'End Date: ', info: anime.endDate),
        InfoText(label: 'Episodes: ', info: anime.numEpisodes.toString()),
        InfoText(label: 'Average Episode Duration: ', info: anime.averageEpisodeDuration.toMinute()),
        InfoText(label: 'Status: ', info: anime.status),
        InfoText(label: 'Rating: ', info: anime.rating),
        InfoText(label: 'Studios: ', info: studios),
        InfoText(label: 'Other Names: ', info: otherNames),
        InfoText(label: 'English Name: ', info: anime.alternativeTitles.en),
        InfoText(label: 'Japanese Name: ', info: anime.alternativeTitles.ja),
      ],
    );
  }

  Widget _buildAnimeBackgroundWidget({required String background}) {
    return WhiteContainer(
      child: Text(
        background,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildImageGalleryWidget({
    required List<Picture> images,
  }) {
    return Column(
      children: [
        const Text(
          'Image Gallery',
          style: TextStyles.mediumText,
        ),
        const SizedBox(height: 5),
        GridView.builder(
          itemCount: images.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 9 / 16,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            final image = images[index];

            return ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => NetworkImageView(imageUrl: image.large),
                    ),
                  );
                },
                child: Image.network(
                  image.medium,
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class WhiteContainer extends StatelessWidget {
  const WhiteContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(15.0),
      color: Colors.white54,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}
