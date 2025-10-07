import 'package:ecomm_395/domain/constant/app_routes.dart';
import 'package:ecomm_395/repository/user_repo.dart';
import 'package:ecomm_395/ui/pages/bloc/userbloc/user_event.dart';

import 'package:ecomm_395/ui/pages/bloc/userbloc/user_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserRepository userRepo;

  UserBloc({required this.userRepo}) : super(UserInitialState()) {
    on<UserRegisterEvent>((event, emit) async{
      emit(UserLoadingState());
      try {
       dynamic res=await userRepo.userRegister(
            name: event.name, email: event.email, password: event.password,mobileNo:event.mobileNo);
       if(res['status']){
         emit(UserSuccessState());
       }else{
         emit(UserErrorState(errMessage: res['message']));
       }

      } catch (e) {
        emit(UserErrorState(errMessage: e.toString()));
      }
    });

    on<UserLoginEvent>((event, emit)async{
      emit(UserLoadingState());
      try{
        dynamic res=await userRepo.userLogin(email: event.email, password: event.password);
        if(res['status']){
          SharedPreferences prefs=await SharedPreferences.getInstance();
          prefs.setString("token", res['tokan']);
          emit(UserSuccessState());
        }else{
          emit(UserErrorState(errMessage: res['message']));
        }
      }catch(e){
        emit(UserErrorState(errMessage: e.toString()));
      }
    });



  }
}