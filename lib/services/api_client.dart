import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://staging.chamberofsecrets.8club.co/v1/',
            ),
          );

  Future<dynamic> fetchExperiences({bool active = true}) async {
    try {
      return _dio.get('experiences', queryParameters: {'active': active});
    } catch (e) {
      rethrow;
    }
  }
}
