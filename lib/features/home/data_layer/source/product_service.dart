import 'package:dio/dio.dart';
import 'package:e_commerce_store/features/home/data_layer/models/product_class.dart';

class ProductService {
  Dio dio = Dio();

  Future<List<ProductClass>> getProducts({String? searchText, int? categoryId}) async {
    try {
      Response response = await dio.get(
        'https://training.tamkeen-dev.com/herafi/public/api/product',
        queryParameters: {
          if(searchText!=null) "search":searchText,

          if(categoryId!=null) "category_id":categoryId
        },
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200) {
        return ProductClass.fromJsonList(response.data);
      } else {
        return [];
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw 'connection error . please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error:$e';
    }
  }

}