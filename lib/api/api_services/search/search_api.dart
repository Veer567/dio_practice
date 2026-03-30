import 'package:dio/dio.dart';
import 'package:dio_practice/api/api_end_point.dart';

import '../../api_client.dart';
import '../../model/common/ApiResponse.dart';
import '../../model/request/movie/search_service.dart';
import '../../model/response/movie/movie_list_response.dart';

class SearchService {
  final _client = client;

  // CancelToken cancels the previous request
  // when user types a new character
  CancelToken? _cancelToken;

  Future<ApiResponse<MovieListResponse>> searchMovies(SearchRequest request) async {
    // Cancel previous in-flight request
    _cancelToken?.cancel();
    _cancelToken = CancelToken();

    return _client.request<MovieListResponse>(
      url: ApiEndPoint.search,
      method: HttpMethod.get,
      queryParams: request.toQueryParams(),
      fromJson: MovieListResponse.fromJson,
      cancelToken: _cancelToken,
    );
  }
}