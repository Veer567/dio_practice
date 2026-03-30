import 'package:dio_practice/api/api_end_point.dart';

class MovieItem {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final String releaseDate;

  const MovieItem({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
  });

  // Full image URLs built from path + size
  String? get posterUrl => posterPath != null
      /*API gives only /abc.jpg
      You convert → full URL*/
      ? '${ApiEndPoint.imageBase}${ApiEndPoint.posterSize}$posterPath'
      : null;

  String? get backdropUrl => backdropPath != null
      ? '${ApiEndPoint.imageBase}${ApiEndPoint.backdropSize}$backdropPath'
      : null;

  factory MovieItem.fromJson(Map<String, dynamic> json) => MovieItem(
    id: json['id'] ?? 0,
    title: json['title'] ?? '',
    overview: json['overview'] ?? '',
    posterPath: json['poster_path'],
    backdropPath: json['backdrop_path'],
    voteAverage: (json['vote_average'] ?? 0).toDouble(),
    releaseDate: json['release_date'] ?? '',
  );
}
