abstract class ApiResponse {
  const ApiResponse();
}

class UserResponse extends ApiResponse {
  final int id;
  final String name;

  const UserResponse({
    required this.id,
    required this.name,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }

  @override
  String toString() => 'UserResponse(id: $id, name: $name)';
}

class ProductResponse extends ApiResponse {
  final int id;
  final String title;
  final double price;

  const ProductResponse({
    required this.id,
    required this.title,
    required this.price,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    return ProductResponse(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }

  @override
  String toString() =>
      'ProductResponse(id: $id, title: $title, price: $price)';
}