import 'package:dio/dio.dart';

class DioClient{
  // DioClient._();

  static final Dio instance = Dio(BaseOptions(
    baseUrl:'http://192.168.1.106:3000/api/' ,
    connectTimeout: const Duration(seconds: 10),
  ));

}