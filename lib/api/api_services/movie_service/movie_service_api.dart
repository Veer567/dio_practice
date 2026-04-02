import 'package:dio_practice/api/api_client.dart';
import 'package:dio_practice/api/api_end_point.dart';
import 'package:dio_practice/api/model/common/api_response.dart';
import 'package:dio_practice/api/model/request/movie/movie_list_request.dart';
import 'package:dio_practice/api/model/response/movie/movie_list_response.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../model/request/movie/movie_detail_request.dart';
import '../../model/response/movie/movie_detail_response.dart';



class MovieService {
  final ApiClient _client = Get.find<ApiClient>();




  Future<ApiResponse<MovieListResponse>> getPopularMovies(
    MovieListRequest request,
  ) {
    return _client.request<MovieListResponse>(
      url: ApiEndPoint.popular,
      method: HttpMethod.get,
      queryParams: request.toQueryParams(),
      fromJson: MovieListResponse.fromJson,
    );
  }

  Future<ApiResponse<MovieListResponse>> getTrendingMovies(MovieListRequest request) {
    return _client.request<MovieListResponse>(
      url: ApiEndPoint.trending,
      method: HttpMethod.get,
      queryParams: request.toQueryParams(),
      fromJson: MovieListResponse.fromJson,
    );
  }
  Future<ApiResponse<MovieDetailResponse>> getMovieDetail(
      MovieDetailRequest request,
      ) {
    return _client.request<MovieDetailResponse>(
      url: '${ApiEndPoint.movie}/${request.movieId}',
      method: HttpMethod.get,
      queryParams: request.toQueryParams(),
      fromJson: MovieDetailResponse.fromJson,
    );
  }
}
