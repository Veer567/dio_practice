class MovieListRequest {
  final int page;
  final String language;

  const MovieListRequest({
    this.page = 1,
    this.language = 'en-US',
  });

  Map<String, dynamic> toQueryParams() => {
    'page': page,
    'language': language,
  };
}