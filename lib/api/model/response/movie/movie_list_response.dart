import 'movie_item.dart';

// Wraps paginated list — used by popular, trending, search, similar
class MovieListResponse {
  final int page;
  final int totalPages;
  final int totalResults;
  final List<MovieItem> results;

  const MovieListResponse({
    required this.page,
    required this.totalPages,
    required this.totalResults,
    required this.results,
  });

  factory MovieListResponse.fromJson(Map<String, dynamic> json) => MovieListResponse(
    page: json['page'] ?? 1,
    totalPages: json['total_pages'] ?? 0,
    totalResults: json['total_results'] ?? 0,
    results: (json['results'] as List? ?? [])
        .map((e) => MovieItem.fromJson(e))
        .toList(),
  );
  // True if no more pages to load
  bool get hasReachedMax => page >= totalPages;
}