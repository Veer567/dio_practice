class ApiResponse<T> {
  final T? data;
  final String? message;

  const ApiResponse({this.data, this.message});

  // Success — data came back, parse it
  factory ApiResponse.fromJson(
      Map<String, dynamic>? json,
      T Function(Map<String, dynamic>) create,
      ) {
    return ApiResponse<T>(
      data: json != null ? create(json) : null,
    );
  }

  // Failure — no data, just error message
  factory ApiResponse.error(String message) {
    return ApiResponse<T>(message: message);
  }

  // data != null means success, data == null means failure
  bool get isSuccess => data != null;
}