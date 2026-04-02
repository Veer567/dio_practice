import 'package:dio_practice/api/api_end_point.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../api_client.dart';
import '../../model/common/api_response.dart';
import '../../model/request/movie/movie_list_request.dart';
import '../../model/response/movie/credits_response.dart';
import '../../model/response/movie/movie_list_response.dart';

class CastService {
  final ApiClient _client = Get.find<ApiClient>();




  //to get info of cast members
  Future<ApiResponse<CreditsResponse>> getCredits(int movieId) {
    return _client.request<CreditsResponse>(
      url: '${ApiEndPoint.movie}/$movieId${ApiEndPoint.credits}',
      method: HttpMethod.get,
      fromJson: CreditsResponse.fromJson,
    );
  }

  //to get similar movies
  Future<ApiResponse<MovieListResponse>> getSimilarMovies(int movieId, MovieListRequest request) {
    return _client.request<MovieListResponse>(
      url: '${ApiEndPoint.movie}/$movieId${ApiEndPoint.similar}',
      method: HttpMethod.get,
      queryParams: request.toQueryParams(),
      fromJson: MovieListResponse.fromJson,
    );
  }
}