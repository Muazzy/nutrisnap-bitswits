import 'dart:convert';

class BaseNetworkResponse {
  // final int? statusCode;
  final String message;
  final dynamic data;
  final String? token;
  final dynamic errors;
  final bool status;

  BaseNetworkResponse({
    // required this.statusCode,
    required this.message,
    required this.status,
    this.data,
    this.token,
    this.errors,
  });

  factory BaseNetworkResponse.fromRawJson(String str) {
    return BaseNetworkResponse.fromJson(json.decode(str));
  }

  factory BaseNetworkResponse.fromJson(Map<String, dynamic> json) {
    print("NetworkResponse.fromJson $json");
    return BaseNetworkResponse(
      status: json["status"] ?? true,
      message: json["message"],
      data: json["data"],
      token: json["token"],
      errors: json["errors"],
    );
  }

  Map<String, dynamic> toJson() => {
        "success": status,
        "message": message,
        "data": data,
        "token": token,
        "errors": errors
      };
}
