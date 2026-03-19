import '../models/api_response.dart';

enum ApiResponseType {
  user,
  product,
}

class ApiResponseFactory {
  static ApiResponse parse(
    ApiResponseType type,
    Map<String, dynamic> json,
  ) {
    switch (type) {
      case ApiResponseType.user:
        return UserResponse.fromJson(json);

      case ApiResponseType.product:
        return ProductResponse.fromJson(json);
    }
  }
}