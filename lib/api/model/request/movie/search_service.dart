class SearchRequest {
  final String query;
  final int page;
  final String language;

  const SearchRequest({
    required this.query,
    this.page = 1,
    this.language = 'en-US',
  });

  Map<String, dynamic> toQueryParams() => {
    'query': query,
    'page': page,
    'language': language,
  };
}