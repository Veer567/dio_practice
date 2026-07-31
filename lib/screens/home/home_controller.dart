import 'package:dio_practice/api/api_services/movie_service/movie_service_api.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../api/api_services/auth/auth_service.dart';
import '../../api/model/request/movie/movie_list_request.dart';
import '../../api/model/response/movie/movie_item.dart';
import '../../core/routes/routes_name.dart';
import '../../core/storage/secure_storage.dart';

class HomeController extends GetxController {
  final MovieService _movieService = Get.find();
  final AuthService _authService = Get.find();


  var isLoading = false.obs;
  var errorMessage = ''.obs;

  late TabController tabController;

  //Popular Movies
  var popularMovie = <MovieItem>[].obs;
  var popularPage = 1.obs;
  var popularLoading = false.obs;
  var popularHasMore = true.obs;
  var popularError = ''.obs;

  var trendingMovies = <MovieItem>[].obs;
  var trendingPage = 1.obs;
  var trendingLoading = false.obs;
  var trendingHasMore = true.obs;
  var trendingError = ''.obs;

  final popularScroll = ScrollController();
  final trendingScroll = ScrollController();

  void init(TickerProvider vsync) {
    tabController = TabController(length: 2, vsync: vsync);

    _initialLoad();

    popularScroll.addListener(_onPopularScroll);
    trendingScroll.addListener(_onTrendingScroll);
  }

  Future<void> _initialLoad() async {
    await fetchPopular();
    await fetchTrending();
  }

  @override
  void onClose() {
    tabController.dispose();
    popularScroll.dispose();
    trendingScroll.dispose();
    super.onClose();
  }

  void _onPopularScroll() {
    if (popularScroll.position.pixels >=
        popularScroll.position.maxScrollExtent * 0.9) {
      fetchPopular();
    }
  }

  void _onTrendingScroll() {
    if (trendingScroll.position.pixels >=
        trendingScroll.position.maxScrollExtent * 0.9) {
      fetchTrending();
    }
  }

  Future<void> fetchPopular() async {
    if (popularLoading.value || !popularHasMore.value) return;

    popularLoading.value = true;

    try {
      final response = await _movieService.getPopularMovies(
        MovieListRequest(page: popularPage.value),
      );

      if (response.isSuccess) {
        popularMovie.addAll(response.data!.results);
        popularHasMore.value = !response.data!.hasReachedMax;
        popularPage.value++;
      } else {
        popularError.value = response.message!;
      }
    } catch (e) {
      popularError.value = e.toString();
    } finally {
      popularLoading.value = false;
    }
  }
  Future<void> fetchTrending() async {
    try {
      if (trendingLoading.value || !trendingHasMore.value) return;

      trendingLoading.value = true;

      final response = await _movieService.getTrendingMovies(
        MovieListRequest(page: trendingPage.value),
      );

      trendingLoading.value = false;

      if (response.isSuccess) {
        trendingMovies.addAll(response.data!.results);
        trendingHasMore.value = !response.data!.hasReachedMax;
        trendingPage++;
        trendingError.value = '';
      } else {
        trendingError.value = response.message!;
      }
    }catch(e){
      trendingError.value = e.toString();
    }finally{
      trendingLoading.value = false;
    }
  }

  Future<void> logout() async {
    await SecureStorage.clearToken();
    await _authService.signOutGoogle();

    Get.offAllNamed(RoutesName.login);
  }
}
