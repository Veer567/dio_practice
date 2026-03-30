import 'package:dio_practice/api/api_end_point.dart';

class CastMember {
  final int id;
  final String name;
  final String character;
  final String? profilePath;

  const CastMember({
    required this.id,
    required this.name,
    required this.character,
    this.profilePath,
  });

  String? get profileUrl => profilePath != null
      ? '${ApiEndPoint.imageBase}${ApiEndPoint.profileSize}$profilePath'
      : null;

  factory CastMember.fromJson(Map<String, dynamic> json) => CastMember(
    id: json['id'],
    name: json['name'] ?? '',
    character: json['character'] ?? '',
    profilePath: json['profile_path'],
  );
}