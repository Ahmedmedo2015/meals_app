import 'package:dio/dio.dart';

abstract class DioHelper {
  static Dio?_dio;
  static Future<void>initializeDio()async{
    _dio = Dio(
      BaseOptions(
        baseUrl: "https://foodish-api.com/",
        connectTimeout: Duration(seconds:20 ),
        receiveDataWhenStatusError: true,
        validateStatus: (status) {
          return(status!<506);
        },
      ),
    );
  }
  static Future<Response>getRequest({
    required String endPoint,
  })async{
    return await _dio!.get(endPoint);
  }
}

