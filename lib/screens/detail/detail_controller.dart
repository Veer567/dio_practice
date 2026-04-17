import 'package:dio_practice/api/api_services/cast/cast_api.dart';
import 'package:dio_practice/api/api_services/movie_service/movie_service_api.dart';
import 'package:dio_practice/api/model/common/api_response.dart';
import 'package:dio_practice/api/model/request/movie/movie_detail_request.dart';
import 'package:dio_practice/api/model/response/movie/cast_member.dart';
import 'package:dio_practice/api/model/response/movie/movie_item.dart';
import 'package:dio_practice/api/model/response/movie/movie_list_response.dart';
import 'package:get/get.dart';

import '../../api/model/request/movie/movie_list_request.dart';
import '../../api/model/response/movie/credits_response.dart';
import '../../api/model/response/movie/movie_detail_response.dart';

class DetailController extends GetxController {
  final MovieService _movieService = Get.find();
  final CastService _castService =  CastService();

  var movie = Rxn<MovieDetailResponse>();

  var isLoading = false.obs;
  var isExpanded = false.obs;

  var errorMessage = RxnString();

  var cast = <CastMember>[].obs;
  var similar = <MovieItem>[].obs;

  @override
  void onReady() {
    super.onReady();

    final args = Get.arguments;
    if (args is int) {
      loadAll(args);
    } else {
      errorMessage.value = 'Invalid movie ID received';
    }
  }

  Future<void> loadAll(int movieId) async {
    // Reset all values first
    isLoading.value = true;
    errorMessage.value = null;
    movie.value = null;
    cast.clear();
    similar.clear();

    try {
      final results = await Future.wait([
        _movieService.getMovieDetail(MovieDetailRequest(movieId: movieId)),
        _castService.getCredits(movieId),
        _castService.getSimilarMovies(movieId, MovieListRequest()),
      ]);

      final detailRes = results[0] as ApiResponse<MovieDetailResponse>;
      final creditsRes = results[1] as ApiResponse<CreditsResponse>;
      final similarRes = results[2] as ApiResponse<MovieListResponse>;

      if (detailRes.isSuccess && detailRes.data != null) {
        movie.value = detailRes.data;
      } else {
        errorMessage.value = detailRes.message ?? 'Failed to load movie';
      }

      if (creditsRes.isSuccess && creditsRes.data != null) {
        cast.assignAll(creditsRes.data!.cast);
      }

      if (similarRes.isSuccess && similarRes.data != null) {
        similar.assignAll(similarRes.data!.results);
      }
    } catch (e) {
      errorMessage.value = 'Something went wrong: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }
}
