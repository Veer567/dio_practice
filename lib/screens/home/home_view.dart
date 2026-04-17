import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio_practice/core/constants.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/spaces.dart';
import 'package:dio_practice/res/string.dart';
import 'package:dio_practice/screens/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../api/model/response/movie/movie_item.dart';
import '../../core/routes/routes_name.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  // ← Important

  late HomeController c;

  @override
  void initState() {
    super.initState();
    c = Get.find<HomeController>();
    c.init(this); // ← Pass 'this' as TickerProvider
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppString.appName,
          style: AppFont.font18.copyWith(color: AppColors.primary),
        ),
        actions: [
          // Search icon
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.toNamed(RoutesName.search),
          ),
          // Logout icon
          IconButton(icon: const Icon(Icons.logout), onPressed: c.logout),
        ],
        bottom: TabBar(
          controller: c.tabController,
          tabs: const [
            Tab(text: AppString.popular),
            Tab(text: AppString.trending),
          ],
        ),
      ),

      //TabBar
      body: TabBarView(
        controller: c.tabController,
        children: [
          Obx(
            () => _buildMovieList(
              movies: c.popularMovie,
              isLoading: c.popularLoading.value,
              error: c.popularError.value,
              scrollController: c.popularScroll,
              hasMore: c.popularHasMore.value,
            ),
          ),
          Obx(
            () => _buildMovieList(
              movies: c.trendingMovies,
              isLoading: c.trendingLoading.value,
              error: c.trendingError.value,
              scrollController: c.trendingScroll,
              hasMore: c.trendingHasMore.value,
            ),
          ),
        ],
      ),
    );
  }

  // Reusable list builder
  Widget _buildMovieList({
    required List<MovieItem> movies,
    required bool isLoading,
    required bool hasMore,
    String? error,
    required ScrollController scrollController,
  }) {
    // First load — show centered spinner
    if (movies.isEmpty && isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // First load error
    if (movies.isEmpty && error != null) {
      return Center(
        child: Text(error, style: const TextStyle(color: Colors.red)),
      );
    }

    return Obx(
      () => ListView.builder(
        controller: scrollController,
        // +1 for loading spinner at bottom
        itemCount: movies.length + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          // Last item — show spinner while loading next page
          if (index == movies.length) {
            return Center(child: CircularProgressIndicator());
          }
          return MovieCard(
            movie: movies[index],
            onTap: () =>
                Get.toNamed(RoutesName.detail, arguments: movies[index].id),
          );
        },
      ),
    );
  }
}

//Movie Card
class MovieCard extends GetResponsiveWidget {
  final MovieItem movie;
  final VoidCallback onTap;

  MovieCard({super.key, required this.movie, required this.onTap});

  @override
  Widget? phone() => _buildCard(
    cardHeight: Constants.movieCardHeight,
    imageWidth: Constants.movieImageWidth,
    verticalPadding: Constants.padding12,
    horizontalPadding: Constants.padding12,
  );

  Widget _buildCard({
    required double cardHeight,
    required double imageWidth,
    required double verticalPadding,
    required double horizontalPadding,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: cardHeight,
        width: double.maxFinite,
        child: Card(
          margin: EdgeInsets.symmetric(
            horizontal: Constants.padding14,
            vertical: Constants.padding12,
          ),
          child: Row(
            children: [
              // ── Poster ──────────────────────────────
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(Constants.cornerRadius8),
                  bottomLeft: Radius.circular(Constants.cornerRadius8),
                ),
                child: movie.posterUrl != null
                    ? AspectRatio(
                        aspectRatio: 2 / 3,
                        child: CachedNetworkImage(
                          imageUrl: movie.posterUrl!,
                          width: imageWidth,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => SizedBox(
                            width: imageWidth,
                            height: cardHeight,
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        ),
                      )
                    : SizedBox(
                        width: imageWidth,
                        child: const Icon(Icons.movie_outlined),
                      ),
              ),

              SpaceW3(),

              // ── Info ─────────────────────────────────
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: verticalPadding,
                    horizontal: horizontalPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppFont.font16.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                           Icon(Icons.star, color: Colors.amber, size:Constants.size16px),

                          SpaceW3(),

                          Text(
                            movie.voteAverage.toStringAsFixed(1),
                            style: TextStyle(fontSize: constants.fontSize14px),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        movie.releaseDate,
                        style: AppFont.font14.copyWith(
                          fontSize: Constants.padding14,
                        ),
                      ),
                      const Spacer(flex: 2),
                      Text(
                        movie.overview,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppFont.font14.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
