import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio_practice/core/constants.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/spaces.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../api/model/response/movie/movie_item.dart';
import '../../screens/detail/detail_binding.dart';
import '../../screens/detail/detail_controller.dart';
import '../../screens/detail/detail_view.dart';

class SimilarMovieCard extends GetResponsiveWidget<DetailController> {
  final MovieItem movie;

   SimilarMovieCard({super.key, required this.movie});

  @override
  Widget? phone() => _buildCard(
    cardWidth: 36.w,
    cardHeight: 20.h,
    textWidth: 35.w,
    padding: 3.w,
    fontSize: 14.sp,
  );

  @override
  Widget? tablet() => _buildCard(
    cardWidth: 20.w,
    cardHeight: 25.h,
    textWidth: 21.w,
    padding: 2.w,
    fontSize: 13.sp,
  );

  Widget _buildCard({
    required double cardWidth,
    required double cardHeight,
    required double textWidth,
    required double padding,
    required double fontSize,
  }) {
    return GestureDetector(
      onTap: () {
        Get.delete<DetailController>(force: true);
        Get.to(
              () => const DetailScreen(),
          binding: DetailBinding(),
          arguments: movie.id,
          preventDuplicates: false,
        );
      },
      child: Padding(
        padding: EdgeInsets.only(right: padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(Constants.cornerRadius12),
              child: movie.posterUrl != null
                  ? CachedNetworkImage(
                imageUrl: movie.posterUrl!,
                width: cardWidth,
                height: cardHeight,
                fit: BoxFit.cover,
                placeholder: (context, url) => SizedBox(
                  width: cardWidth,
                  height: cardHeight,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => SizedBox(
                  width: cardWidth,
                  height: cardHeight,
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),
              )
                  : SizedBox(
                width: cardWidth,
                height: cardHeight,
                child: const Icon(Icons.image),
              ),
            ),

            SpaceH10(),

            SizedBox(
              width: textWidth,
              child: Text(
                movie.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFont.font14.copyWith(
                  color: AppColors.white,
                  fontSize: fontSize,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
