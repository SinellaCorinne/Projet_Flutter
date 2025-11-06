import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "http://10.212.166.6:8000/api/", // adapte l’IP
     
    ),
  );

  static Future<String> sendMessage(String message) async {
    try {
      final response = await _dio.post(
        "mistral-chat/",
        data: {"message": message},
      );
      return response.data["reply"] ?? "Pas de réponse.";
    } catch (e) {
      return "Erreur: $e";
    }
  }
}
