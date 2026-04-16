import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/string.dart';
import 'package:dio_practice/screens/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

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
            return  Padding(
              padding: EdgeInsets.all(4.w),
              child: Center(child: CircularProgressIndicator()),
            );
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
    cardHeight: 17.h,
    imageWidth: 25.w,
    imageHeight: 13.h,
    verticalPadding: 1.h,
    horizontalPadding: 2.w,
  );

  @override
  Widget? tablet() => _buildCard(
    cardHeight: 25.h,
    imageWidth: 23.w,
    imageHeight: 15.h,
    verticalPadding: 2.h,
    horizontalPadding: 1.w,
  );

  Widget _buildCard({
    required double cardHeight,
    required double imageWidth,
    required double imageHeight,
    required double verticalPadding,
    required double horizontalPadding,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: cardHeight,
        width: double.maxFinite,
        child: Card(
          margin: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          child: Row(
            children: [
              // ── Poster ──────────────────────────────
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
                child: movie.posterUrl != null
                    ? AspectRatio(
                  aspectRatio: 2 / 3,
                  child: CachedNetworkImage(
                    imageUrl: movie.posterUrl!,
                    width: imageWidth,
                    height: imageHeight,
                    fit: BoxFit.contain,
                      placeholder: (context, url) => SizedBox(
                        width: imageWidth,
                        height: cardHeight,
                        child: const Center(child: CircularProgressIndicator()),
                      )
                  ),
                )
                    : SizedBox(
                  width: imageWidth,
                  height: imageHeight,
                  child: const Icon(Icons.movie_outlined),
                ),
              ),
              SizedBox(width: 1.w),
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
                        style: AppFont.font16.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          SizedBox(width: 1.w),
                          Text(
                            movie.voteAverage.toStringAsFixed(1),
                            style: TextStyle(fontSize: 14.sp),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        movie.releaseDate,
                        style: AppFont.font14.copyWith(fontSize: 13.sp),
                      ),
                      const Spacer(flex: 2),
                      Text(
                        movie.overview,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppFont.font14.copyWith(fontWeight: FontWeight.w500),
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