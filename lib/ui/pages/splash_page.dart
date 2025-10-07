

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/constant/app_routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2), () async{
      String Nextpage=AppRoutes.LoginScreen;
      SharedPreferences pref=await SharedPreferences.getInstance();
     String  token=pref.getString("token")??"";
     if(token.isNotEmpty){
       Nextpage=AppRoutes.Dashboard;
     }

      Navigator.pushReplacementNamed(context, Nextpage);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors:[
            Colors.orange,
            Colors.red,
          ],
              begin: Alignment.topRight,
              end: Alignment.bottomCenter,
            stops: [0.2,0.8]
          )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/splash.png",height: MediaQuery.of(context).size.height*0.4,),
            //Text("Welcome to EComm",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),)
          ],
        ),
      ),
    );
  }
}
