import 'package:ecomm_395/domain/constant/app_urls.dart';

import '../helper/api_helper.dart';

class UserRepository{
  ApiHelper apiHelper;

  UserRepository({required this.apiHelper});
  Future<dynamic>userRegister({required String name,required String email,required String password,required String mobileNo})async{
 try{
   return await apiHelper.postApi(url: Urls.registerUrl, body:{
     "name":name,
     "email":email,
     "password":password,
     "mobile_number":mobileNo,

   },isAuth:true);
 }catch(e){
   rethrow;
 }
  }

  Future<dynamic>userLogin({required String email,required String password})async{
 try{
   return await apiHelper.postApi(url: Urls.loginUrl, body:{
     "email":email,
     "password":password
   },isAuth:true,
   );
 }catch(e){
   rethrow;
 }
  }

}