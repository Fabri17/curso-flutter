import 'package:dio/dio.dart';
import 'package:flutter_course/utils/models/gatito_model.dart';

class GatitoApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.thecatapi.com/v1/images/search',
      queryParameters: {'limit': 10},
    ),
  );

  Future<List<GatitoModel>> getGatitos() async {
    try {
      final response = await _dio.get('');
      if (response.statusCode == 200) {
        final data = response.data as List;
        return data.map((json) => GatitoModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load gatitos');
      }
    } catch (e) {
      throw Exception('Failed to load gatitos: $e');
    }
  }

  //No existe en la API Rest de gatitos
  /*Future<bool> postGatitos(GatitoModel gatito) async {
    try {
      final response = await _dio.post(
        '/post-gatitos',
        data: {
          'id': gatito.id,
          'url': gatito.imageUrl,
          'width': gatito.width,
          'height': gatito.height,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Failed to load gatitos: $e');
    }
  }*/
}
