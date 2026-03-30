import 'cast_member.dart';

class CreditsResponse {
  final int movieId;
  final List<CastMember> cast;

  const CreditsResponse({
    required this.movieId,
    required this.cast,
  });

  factory CreditsResponse.fromJson(Map<String, dynamic> json) => CreditsResponse(
    movieId: json['id'],
    cast: (json['cast'] as List? ?? [])
        .map((e) => CastMember.fromJson(e))
        .toList(),
  );
}