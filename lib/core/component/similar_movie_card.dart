import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:dio_practice/res/font.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../api/model/response/movie/movie_item.dart';
import '../../screens/detail/detail_binding.dart';
import '../../screens/detail/detail_controller.dart';
import '../../screens/detail/detail_view.dart';

class SimilarMovieCard extends StatelessWidget {
  final MovieItem movie;

  const SimilarMovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // similar_movie_card.dart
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
        padding: EdgeInsets.only(right: 3.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: movie.posterUrl != null
                  ? CachedNetworkImage(
                    imageUrl: movie.posterUrl!,
                    width: 36.w,
                    height: 20.h,
                    fit: BoxFit.cover,
                  )
                  : SizedBox(
                width: 36.w,
                height: 20.h,
                child: Icon(Icons.image),
              ),
            ),
            SizedBox(height: 1.h),
            SizedBox(
              width: 35.w,
              child: Text(
                movie.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppFont.font14.copyWith(
                    color: AppColors.white
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

