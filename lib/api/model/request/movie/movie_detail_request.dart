class MovieDetailRequest {
  final int movieId;
  final String language;

  const MovieDetailRequest({
    required this.movieId,
    this.language = 'en-US',
  });

  Map<String, dynamic> toQueryParams() => {
    'language': language,
  };
}