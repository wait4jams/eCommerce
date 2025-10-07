import '../domain/constant/app_urls.dart';
import '../helper/api_helper.dart';

class ProductRepository {
  ApiHelper apiHelper;

  ProductRepository({required this.apiHelper});
  Future<dynamic>fetchProduct()async{
    try{
      return await apiHelper.postApi(url: Urls.fetchProductUrl);
    }catch(e){
      rethrow;
    }
  }
}