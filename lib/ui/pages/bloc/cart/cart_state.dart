import 'package:ecomm_395/models/cart_model.dart';

abstract class CartState{}

class CartInitialState extends CartState{}

class CartLoadingState extends CartState{}

class CartSuccessState extends CartState{
  List<CartItem>?mCartList;
  CartSuccessState({this.mCartList});

}
/*class CartLoadedState extends CartState{
  List<CartItem> mCartItems;
  CartLoadedState({required this.mCartItems});
}*/

class CartErrorState extends CartState{
  String errMsg;
  CartErrorState({required this.errMsg});
}
