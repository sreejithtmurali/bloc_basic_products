import 'dart:math';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class Dioclint {
  late Dio dio;
  var logger=Logger();
  Dioclint(){
    dio=Dio();
    dio.options.baseUrl="https://dummyjson.com";
    dio.options.headers={
      "Accept":'application/json',
      "Content-Type":"application/json"
    };
    dio.options.connectTimeout=const Duration(seconds: 10);
    dio.options.receiveTimeout=const Duration(seconds: 10);
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options,handler){
          logger.i("url:::${options.baseUrl}${options.path}");
          logger.i("hedders:::${options.headers}");
          logger.i("data:::${options.data??""}");
          handler.next(options);
        },
        onResponse: (response,handler){
          logger.i("data:::${response.data??""}");
          handler.next(response);
        },
        onError: (error,handler){
          logger.e("errorMsg:::${error.message??""}");
          logger.e("errorResponse:::${error.response?.data??""}");

          handler.next(error);
        },
      )
    );
  }
}