
import 'package:dio_practice/core/constants.dart';
import 'package:dio_practice/res/string.dart';
import 'package:dio_practice/screens/search/search_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../res/app_colors.dart';
import '../../res/font.dart';
import '../../core/Component/similar_movie_card.dart';

class SearchScreen extends GetView<SearchyController> {
  const SearchScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          //  Search Bar
          SliverAppBar(
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.white,
              ),
              onPressed: () => Get.back(),
            ),

            pinned: true,
            title: Padding(
              padding:  EdgeInsets.symmetric(horizontal: Constants.padding6),
              child: TextField(
                controller: controller.searchController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: AppString.search,
                  hintStyle: const TextStyle(color: Colors.grey),
                  suffixIcon: controller.searchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.grey),
                    onPressed: () {
                      controller.clearSearch();
                    },
                  )
                      : null,
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          // Loading State
          Obx(() => controller.isLoading.value
              ? const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          )
              : const SliverToBoxAdapter()),

          // Error State
          Obx(() => controller.errorMessage.value.isNotEmpty
              ? SliverFillRemaining(
            child: Center(
              child: Text(
                controller.errorMessage.value,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          )
              : const SliverToBoxAdapter()),

          // Empty / Initial State
          Obx(() => (controller.query.value.isEmpty && controller.searchResults.isEmpty)
              ? SliverFillRemaining(
            child: Center(
              child: Text(AppString.search, style: AppFont.font14),
            ),
          )
              : const SliverToBoxAdapter()),

          // No Results
          Obx(() => (controller.query.value.isNotEmpty &&
              !controller.isLoading.value &&
              controller.searchResults.isEmpty &&
              controller.errorMessage.value.isEmpty)
              ? SliverFillRemaining(
            child: Center(
              child: Text(AppString.notFound, style: AppFont.font14),
            ),
          )
              : const SliverToBoxAdapter()),

          // Search Results Grid
          Obx(() => controller.searchResults.isNotEmpty
              ? SliverPadding(
            padding:  EdgeInsets.all(Constants.padding20),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, i) => SimilarMovieCard(movie: controller.searchResults[i]),
                childCount: controller.searchResults.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.65,
              ),
            ),
          )
              : const SliverToBoxAdapter()),
        ],
      ),
    );
  }
}