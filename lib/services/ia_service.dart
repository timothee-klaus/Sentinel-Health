import 'package:dio/dio.dart';

class IAService {
  final Dio dio = Dio();

  Future<String> analyzeText(String input) async {
    final response = await dio.post(
      'https://api-inference.huggingface.co/models/your-model-id',
      data: {'inputs': input},
      options: Options(headers: {
        'Authorization': 'Bearer YOUR_HF_API_KEY',
        'Content-Type': 'application/json',
      }),
    );

    return response.data.toString(); // adapte selon le format de réponse
  }
}
