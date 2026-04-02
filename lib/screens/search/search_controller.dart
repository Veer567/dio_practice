import 'dart:async';
import 'package:dio_practice/api/api_services/search/search_api.dart';
import 'package:dio_practice/api/model/request/movie/search_service.dart'; // Make sure this is correct
import 'package:dio_practice/api/model/response/movie/movie_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SearchyController extends GetxController {
  final SearchService _searchService = Get.find();   // or SearchService() if not using Get.find

  final searchController = TextEditingController();

  // Reactive State
  final RxList<MovieItem> searchResults = <MovieItem>[].obs;
  final  isLoading = false.obs;
  final errorMessage = RxString('');   // or RxnString()
  final  query = ''.obs;

  Timer? _debounce;

  @override
  void onInit() {
    super.onInit();
    // Listen to text changes
    searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final String currentQuery = searchController.text.trim();

    query.value = currentQuery;

    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (currentQuery.isEmpty) {
        searchResults.clear();
        errorMessage.value = '';
      } else {
        _performSearch(currentQuery);
      }
    });
  }

  Future<void> _performSearch(String query) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _searchService.searchMovies(
        SearchRequest(query: query),
      );

      if (response.isSuccess && response.data != null) {
        searchResults.assignAll(response.data!.results);
      } else {
        errorMessage.value = response.message ?? 'Something went wrong';
        searchResults.clear();
      }
    } catch (e) {
      errorMessage.value = 'Failed to search movies';
      searchResults.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void clearSearch() {
    searchController.clear();
    searchResults.clear();
    errorMessage.value = '';
  }

  @override
  void onClose() {
    _debounce?.cancel();
    searchController.dispose();
    _searchService.cancel();        // if your service has cancel method
    super.onClose();
  }
}