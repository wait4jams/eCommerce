import '../domain/constant/app_urls.dart';
import '../helper/api_helper.dart';

class CartRepo {
  ApiHelper apiHelper;

  CartRepo({required this.apiHelper});

  Future<dynamic> addCart(
      {required int productId, required int quantity,required int userId}) async {
try{
  return await apiHelper.postApi(url: Urls.addCartUrl,body:{

    "user_id":userId,
    "product_id":productId,
    "quantity":quantity
  });
}catch(e){
  rethrow;
}
  }

  Future<dynamic> fetchCartItem()async{
    try{
      return await apiHelper.getApi(url: Urls.fetchCartUrl);
    }catch(e){
      rethrow;
    }
  }
}