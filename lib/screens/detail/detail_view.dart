import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio_practice/core/Component/similar_movie_card.dart';
import 'package:dio_practice/core/constants.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/spaces.dart';
import 'package:dio_practice/res/string.dart';
import 'package:dio_practice/screens/detail/detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart' hide ScreenType;

import '../../api/model/response/movie/cast_member.dart';

class DetailScreen extends GetView<DetailController> {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      if (controller.errorMessage.value != null &&
          controller.movie.value == null) {
        //
        return Scaffold(
          body: Center(child: Text(controller.errorMessage.value ?? 'Error')),
        );
      }

      if (controller.movie.value == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      final movie = controller.movie.value!;

      return Scaffold(
        body: Stack(
          children: [
            //Background image
            backdropImage(movie.backdropUrl ?? ''),
            CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                //Appbar
                SliverAppBar(
                  centerTitle: true,
                  stretch: true,
                  expandedHeight: 76.sp,
                  pinned: true,

                  leading: IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.white,
                    ),
                    onPressed: () => Get.back(),
                  ),
                  title: Text(movie.title, style: AppFont.font18),

                  actions: [
                    IconButton(
                      icon: const Icon(Icons.favorite, color: AppColors.red),
                      onPressed: () {},
                    ),
                  ],

                  flexibleSpace: FlexibleSpaceBar(
                    collapseMode: CollapseMode.parallax, // smoother collapse
                    background: Stack(
                      fit: StackFit.passthrough,
                      children: [
                        // Blurred backdrop
                        if (movie.backdropUrl != null)
                          ColorFiltered(
                            colorFilter: ColorFilter.mode(
                              AppColors.dark.withValues(alpha: 0.5),
                              BlendMode.darken,
                            ),
                            child: CachedNetworkImage(
                              imageUrl: movie.backdropUrl!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        // Centered poster card
                        Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: Constants.padding20),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                Constants.cornerRadius16,
                              ),
                              child: movie.posterUrl != null
                                  ? CachedNetworkImage(
                                      imageUrl: movie.posterUrl!,
                                      width: 55.sp,
                                      height: 65.sp,
                                      fit: BoxFit.contain,
                                    )
                                  : SpaceH20(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(Constants.padding16),
                    child: Column(
                      children: [
                        //Meta-Data
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _metaPill(
                              Icons.calendar_today_outlined,
                              movie.releaseDate.split('-').first,
                            ),
                            _dividerLine(),
                            _metaPill(
                              Icons.access_time_outlined,
                              movie.runtimeFormatted,
                            ),
                            _dividerLine(),
                            _metaPill(
                              Icons.movie_filter_outlined,
                              movie.genres.isNotEmpty
                                  ? movie.genres.first
                                  : 'N/A',
                            ),
                          ],
                        ),
                        SpaceH10(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.star,
                              color: AppColors.amber,
                              size: 18.sp,
                            ),

                            SpaceW3(),
                            Text(
                              movie.voteAverage.toStringAsFixed(1),
                              style: AppFont.font16.copyWith(
                                color: AppColors.amber,
                              ),
                            ),
                          ],
                        ),
                        SpaceH20(),

                        //Share&download
                        Row(
                          mainAxisAlignment: .center,
                          children: [
                            _trailerButton(),
                            SpaceW10(),
                            _iconActionButton(Icons.download_outlined),
                            SpaceW10(),
                            _iconActionButton(Icons.open_in_new_outlined),
                          ],
                        ),
                        SpaceH40(),

                        //Storyline
                        _title(AppString.storyline),

                        SpaceH20(),

                        Obx(
                          () => Text(
                            movie.overview,
                            maxLines: controller.isExpanded.value ? null : 4,
                            overflow: controller.isExpanded.value
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis,
                            style: AppFont.storyLine,
                          ),
                        ),

                        SpaceH10(),

                        Obx(
                          () => GestureDetector(
                            onTap: controller.toggleExpanded,
                            child: Text(
                              controller.isExpanded.value
                                  ? AppString.less
                                  : AppString.more,
                              style: AppFont.font16.copyWith(
                                fontWeight: .bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),

                        SpaceH40(),

                        //Cast details
                        _title(AppString.castCrew),

                        SpaceH20(),

                        Obx(() {
                          if (controller.cast.isEmpty) return SizedBox();
                          return SizedBox(
                            height: 7.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.cast.take(10).length,
                              itemBuilder: (_, i) =>
                                  CastCard(member: controller.cast[i]),
                            ),
                          );
                        }),

                     SpaceH40(),

                        //Similar Movies
                        _title(AppString.similar),

                        SpaceH20(),
                        Obx(() {
                          if (controller.similar.isEmpty) return SizedBox();
                          final isTablet =
                              MediaQuery.of(Get.context!).size.shortestSide >=
                              600;

                          return SizedBox(
                            height: isTablet ? 30.h : 25.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.similar.length,
                              itemBuilder: (_, i) => SimilarMovieCard(
                                movie: controller.similar[i],
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  //Meta Pill Widget
  Widget _metaPill(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: AppColors.whiteGray, size: 16.sp),
        SizedBox(width: 1.w),
        Text(label, style: AppFont.font14.copyWith(color: AppColors.whiteGray)),
      ],
    );
  }

  //_dividerLine Widget
  Widget _dividerLine() => Padding(
    padding: EdgeInsets.symmetric(horizontal: Constants.padding20),
    child: SizedBox(
      height: 2.h,
      child: VerticalDivider(color: AppColors.dark),
    ),
  );

  //Trailer Button
  Widget _trailerButton() {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: Constants.padding20, vertical: Constants.padding10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Constants.cornerRadius30)),
      ),
      icon: const Icon(Icons.play_arrow),
      label: Text(
        AppString.trailer,
        style: AppFont.font16.copyWith(
          fontWeight: .w500,
          color: AppColors.whiteGray,
        ),
      ),
      onPressed: () {},
    );
  }

  // Download & Share
  Widget _iconActionButton(IconData icon) {
    return Container(
      padding:  EdgeInsets.all(Constants.padding12),
      decoration: BoxDecoration(
        color: AppColors.dark200,
        borderRadius: BorderRadius.circular(Constants.cornerRadius40),
      ),
      child: Icon(icon, color: AppColors.primary, size: 20.sp),
    );
  }

  //Common Text
  Widget _title(String title) {
    return Align(
      alignment: .centerStart,
      child: Text(title, style: AppFont.font18),
    );
  }

  //Background image widget
  Widget backdropImage(String image) {
    return Stack(
      fit: StackFit.expand,
      children: [
        CachedNetworkImage(imageUrl: image, fit: BoxFit.cover),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(color: Colors.black.withValues(alpha: 0.3)),
        ),
      ],
    );
  }
}

//Cast Card
class CastCard extends GetResponsiveWidget {
  final CastMember member;

  CastCard({super.key, required this.member});

  @override
  Widget? phone() =>   _buildCard(
    radius: 28,
    nameWidth: 20.w,
    nameHeight: 2.h,
    charWidth: 18.w,
    padding: 12,
  );

  @override
  Widget? tablet() => _buildCard(
    radius: 32,
    nameWidth: 15.w,
    nameHeight: 3.h,
    charWidth: 12.w,
    padding: 16,
  );

  Widget _buildCard({
    required double radius,
    required double nameWidth,
    required double nameHeight,
    required double charWidth,
    required double padding,
  }) {
    return Padding(
      padding: EdgeInsets.only(right: padding),
      child: Row(
        children: [
          // ── Circular Avatar ────────────────────────
          CircleAvatar(
            radius: radius,
            backgroundImage: member.profileUrl != null
                ? CachedNetworkImageProvider(member.profileUrl!)
                : null,
            child: member.profileUrl == null
                ? Text(member.name[0], style: AppFont.font18)
                : null,
          ),
          SpaceW8(),
          // ── Name & Character ───────────────────────
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: nameHeight,
                width: nameWidth,
                child: Text(
                  member.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppFont.font14.copyWith(color: AppColors.white),
                ),
              ),
              SizedBox(
                width: charWidth,
                child: Text(
                  member.character,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppFont.font14.copyWith(color: AppColors.grey),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
