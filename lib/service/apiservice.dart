import 'package:bloc_basic_products/models/RespProducts.dart';
import 'package:bloc_basic_products/service/dioclint.dart';
import 'package:dio/dio.dart';

class Apiservice {
  late Dio _dio;
  Apiservice() {
    _dio = Dioclint().dio;
  }

  Future<List<Products>?> fetchproduct() async {
    try {
     var response=await _dio.get("/products");
     if(response.statusCode==200){
       var resp=RespProducts.fromJson(response.data);
       return resp.products;
     }
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
