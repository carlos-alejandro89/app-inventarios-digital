class ApiStatus {
  final bool status;
  final int code;
  final String description;
  final String message;
  final String technicalDetail;

  ApiStatus({
    required this.status,
    required this.code,
    required this.description,
    required this.message,
    required this.technicalDetail,
  });

  // Método para crear una instancia de Status a partir de un mapa de datos
  factory ApiStatus.fromJson(Map<String, dynamic> json) {
    return ApiStatus(
      status: json['status'],
      code: json['code'],
      description: json['description'],
      message: json['message'],
      technicalDetail: json['technicaldetail'],
    );
  }

  // Método para convertir una instancia de Status a un mapa de datos
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'code': code,
      'description': description,
      'message': message,
      'technicaldetail': technicalDetail,
    };
  }
}

class ApiResponse {
  final ApiStatus status;
  final dynamic data; // Usamos dynamic porque data puede ser cualquier cosa, incluso null.

  ApiResponse({
    required this.status,
    this.data,
  });

  // Método para crear una instancia de ApiResponse a partir de un mapa de datos
  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: ApiStatus.fromJson(json['status']),
      data: json['data'],
    );
  }

  // Método para convertir una instancia de ApiResponse a un mapa de datos
  Map<String, dynamic> toJson() {
    return {
      'status': status.toJson(),
      'data': data,
    };
  }
}
