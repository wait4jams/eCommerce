import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'app_exception.dart';

class ApiHelper {
  Future<dynamic> postApi({
    required String url,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    bool isAuth=false,
  }) async {

    if(!isAuth){
      headers ??= {};
      SharedPreferences pref=await SharedPreferences.getInstance();
      String token=pref.getString("token")??"";
      print(">>>>>> $token");
      headers["Authorization"] = "Bearer $token";
    }
    try {
      print("url $url");
      http.Response response = await http.post(
        Uri.parse(url),
        body: body != null ? jsonEncode(body) : null,
        headers: headers ?? {},
      );

      print(response.body);
      print(response.statusCode);
      print('response.statusCode');

      return returnResponse(response);
    } on SocketException catch (e) {
      throw SocketException("No Internet Connection");
    } catch (e) {
      throw UnknownException("Unknown Error ${e.toString()}");
    }
  }

  Future<dynamic> getApi({required String url,Map<String, String>? headers,}) async {
    headers ??= {};
    SharedPreferences pref=await SharedPreferences.getInstance();
    String token=pref.getString("token")??"";
    print(">>>>>> $token");
    headers["Authorization"] = "Bearer $token";
    try {
      http.Response response = await http.get(Uri.parse(url));
      return returnResponse(response);
    } on SocketException catch (e) {
      throw SocketException("No Internet");
    } catch (e) {
      throw UnknownException("Unknown Error");
    }
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return jsonDecode(response.body);
      case 400:
        throw BadRequestException("Bad Request");
      case 401:
        throw UnAuthorizedException("Unauthorized");
      case 404:
        throw NotFoundException("Not Found");
      case 500:
        throw ServerException("Server Error");
      default:
        throw UnknownException("Unknown Error");
    }
  }
}
