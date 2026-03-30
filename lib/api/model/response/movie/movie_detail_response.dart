
import 'package:dio_practice/api/api_end_point.dart';

class MovieDetailResponse {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final String releaseDate;
  final int runtime;
  final List<String> genres;

  const MovieDetailResponse({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
    required this.runtime,
    required this.genres,
  });
  String? get posterUrl => posterPath != null
      ? '${ApiEndPoint.imageBase}${ApiEndPoint.posterSize}$posterPath'
      : null;

  String? get backdropUrl => backdropPath != null
      ? '${ApiEndPoint.imageBase}${ApiEndPoint.backdropSize}$backdropPath'
      : null;
  // e.g. '2h 28m'
  String get runtimeFormatted {
    final h = runtime ~/ 60;
    final m = runtime % 60;
    return h > 0 ? '${h}h ${m}m' : '${m}m';
  }

  factory MovieDetailResponse.fromJson(Map<String, dynamic> json) => MovieDetailResponse(
    id: json['id'],
    title: json['title'] ?? '',
    overview: json['overview'] ?? '',
    posterPath: json['poster_path'],
    backdropPath: json['backdrop_path'],
    voteAverage: (json['vote_average'] ?? 0).toDouble(),
    releaseDate: json['release_date'] ?? '',
    runtime: json['runtime'] ?? 0,
    genres: (json['genres'] as List? ?? [])
        .map((g) =>(g['name'] ?? '') as String)
        .toList(),
  );
}