class AuthModel {
  final String message;
  final bool status;
  final Map? data;

  AuthModel({required this.message, required this.status, required this.data});
  factory AuthModel.fromJson(Map json) {
    return AuthModel(
      message: json["message"],
      status: json["status"],
      data: json["data"],
    );
  }
}
