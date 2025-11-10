import 'package:dio/dio.dart';
import 'package:e_commerce_store/features/home/data_layer/models/category_class.dart';

class CategoryService {
  Dio dio = Dio();

  Future<List<CategoryClass>> getCategories() async {
    try {
      Response response = await dio.get(
        'https://training.tamkeen-dev.com/herafi/public/api/category',
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200) {
        return CategoryClass.fromJsonList(response.data);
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