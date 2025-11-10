import 'package:dio/dio.dart';
import 'package:e_commerce_store/features/auth/data_layer/source/auth_service.dart';
import 'package:e_commerce_store/features/favorite/data_layer/models/favorite_class.dart';

class FavoriteService {
  Dio dio = Dio();
  AuthService authService = AuthService();

  Future<List<FavoriteClass>> getFavProducts() async {
    try {
      Response response = await dio.get(
        'https://training.tamkeen-dev.com/herafi/public/api/favorite',
        options: Options(headers: {
        'Accept': 'application/json',
        "Authorization":"Bearer ${authService.box.read('token')}"}),
      );
      if (response.statusCode == 200) {
        return FavoriteClass.fromFavJsonList(response.data);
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


  Future <bool> addToFav(int productId)async{
    try{
    Response response = await dio.post("https://training.tamkeen-dev.com/herafi/public/api/favorite",
    data: {
      "product_id":productId
    },
    options: Options(
      headers: {
        'Accept': 'application/json',
        "Authorization":"Bearer ${authService.box.read('token')}"
      }
    ));
    if(response.statusCode==200)
    {
      return true;
    }
    else{
      return false;
    }
  }on DioException catch(e){
      if(e.type==DioExceptionType.connectionTimeout || e.type==DioExceptionType.connectionError)
      {
        throw 'Connection error, Please check your internet';
      }
      throw e.response?.data["message"];
    }catch (e){
      throw 'Unexpected error: $e';
    }
  }


  Future <bool> removeFav(int productId)async{
    try{
    Response response = await dio.delete("https://training.tamkeen-dev.com/herafi/public/api/favorite/$productId",
    options: Options(
      headers: {
        'Accept': 'application/json',
        "Authorization":"Bearer ${authService.box.read('token')}"
      }
    ));
    if(response.statusCode==200)
    {
      return true;
    }
    else{
      return false;
    }
  }on DioException catch(e){
      if(e.type==DioExceptionType.connectionTimeout || e.type==DioExceptionType.connectionError)
      {
        throw 'Connection error, Please check your internet';
      }
      throw e.response?.data["message"];
    }catch (e){
      throw 'Unexpected error: $e';
    }
  }
}