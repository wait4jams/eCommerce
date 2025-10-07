import 'package:ecomm_395/domain/constant/app_routes.dart';
import 'package:ecomm_395/helper/api_helper.dart';
import 'package:ecomm_395/repository/cart_repo.dart';
import 'package:ecomm_395/repository/product_repo.dart';
import 'package:ecomm_395/repository/user_repo.dart';
import 'package:ecomm_395/ui/pages/bloc/cart/cart_bloc.dart';
import 'package:ecomm_395/ui/pages/bloc/productBloc/product_bloc.dart';
import 'package:ecomm_395/ui/pages/bloc/userbloc/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MultiBlocProvider(providers: [
    BlocProvider(create:(context)=>UserBloc(userRepo:UserRepository(apiHelper:ApiHelper()))),
    BlocProvider(create: (context)=>ProductBloc(productRepository: ProductRepository(apiHelper: ApiHelper()))),
    BlocProvider(create: (context)=>CartBloc(cartRepo: CartRepo(apiHelper: ApiHelper()))),
  ], child:const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    initialRoute:AppRoutes.SplashScreen,
      routes:AppRoutes.mRoutes
    );
  }
}

