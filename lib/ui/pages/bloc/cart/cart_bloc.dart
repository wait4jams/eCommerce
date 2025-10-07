import 'package:ecomm_395/models/cart_model.dart';
import 'package:ecomm_395/repository/cart_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<cartEvent, CartState>{
  CartRepo cartRepo;

  CartBloc({required this.cartRepo}) : super(CartInitialState()){
    on<addCartEvent>((event,emit)async{
      emit(CartLoadingState());
      try{
        dynamic res=await cartRepo.addCart(productId:event.productId, quantity:event.quantity, userId:event.userId??0);
        if(res["status"]=="true" || res["status"]){
          emit(CartSuccessState());
        } else {
          emit(CartErrorState(errMsg: res["message"]));
        }

      }catch(e){
        emit(CartErrorState(errMsg: e.toString()));
      }
    });
    on<FetchCartItem>((event,emit)async{
      emit(CartLoadingState());
 try{
   dynamic res=await cartRepo.fetchCartItem();
   if(res["status"]=="true" || res["status"]){
     CartResponse response = CartResponse.fromJson(res);
     List<CartItem> cartList = response.data ?? [];
     emit(CartSuccessState(mCartList: cartList));
   }else{
     emit(CartErrorState(errMsg:res["message"]));
   }
 }catch(e){
   emit(CartErrorState(errMsg: e.toString()));
 }
    });
  }
}