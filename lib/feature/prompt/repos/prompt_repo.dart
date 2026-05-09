import 'dart:typed_data';
import 'dart:developer'; // use this for log()

import 'package:dio/dio.dart';

class PromptRepo {
  static Future<Uint8List?> generatingImage(String prompt) async {
    try {
      const String url =
          'https://api.vyro.ai/v2/image/generations'; // removed space

      // Headers
      Map<String, dynamic> headers = {
        'Authorization':
            'Bearer vk-b9HxEsLVxT7DBHDr38KofC2cfEDTrla9f7gOKhV1R3MF1V',
      };

      // Payload
      Map<String, dynamic> payload = {
        'prompt': prompt,
        'style': 'realistic',
        'aspect_ratio': '1:1',
        'seed': '5',
      };

      // FormData
      FormData formData = FormData.fromMap(payload);

      // Dio client
      Dio dio = Dio();
      dio.options = BaseOptions(
        headers: headers,
        responseType: ResponseType.bytes, // expect raw bytes
      );

      // API Call
      final response = await dio.post(url, data: formData);

      if (response.statusCode == 200) {
        log("Response type: ${response.data.runtimeType}");
        Uint8List uint8List = Uint8List.fromList(response.data);
        return uint8List; // ✅ return bytes
      } else {
        log("Error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      log("Exception: $e");
      return null;
    }
  }
}
