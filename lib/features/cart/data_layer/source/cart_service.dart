import 'package:dio/dio.dart';
import 'package:e_commerce_store/features/auth/data_layer/source/auth_service.dart';
import 'package:e_commerce_store/features/cart/data_layer/models/cart_class.dart';

class CartService {
  Dio dio = Dio();
  AuthService authService = AuthService();

  Future <List<CartClass>> getCartProducts()async{
    try{
      Response response = await dio.get('https://training.tamkeen-dev.com/herafi/public/api/cart',
       options: Options(headers: {
        'Accept': 'application/json',
        "Authorization":"Bearer ${authService.box.read('token')}"}),
      );
      if (response.statusCode == 200) {
        return CartClass.fromCartJsonList(response.data);
      } else {
        return [];
      }
    }on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw 'connection error . please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error:$e';
    }
  }

  Future <bool> addToCart (int productId, int quantity)async{
    try{
      Response response = await dio.post('https://training.tamkeen-dev.com/herafi/public/api/cart',
      data: {
        "product_id": productId,
        "product_variant_id": productId,
        "quantity": quantity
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

  Future <bool> removeCart (int cartId)async{
    try{
      Response response = await dio.delete("https://training.tamkeen-dev.com/herafi/public/api/cart/$cartId",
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
      if(e.type==DioExceptionType.connectionTimeout || e.type==DioExceptionType.connectionError){
        throw 'Connection error, Please check your internet';
      }
      throw e.response?.data["message"];
    }catch(e){
      throw 'Unexpected error: $e';
    }
  }





}