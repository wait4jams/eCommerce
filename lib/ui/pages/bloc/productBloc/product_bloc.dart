import 'package:ecomm_395/models/product_model.dart';
import 'package:ecomm_395/repository/product_repo.dart';
import 'package:ecomm_395/ui/pages/bloc/productBloc/product_event.dart';
import 'package:ecomm_395/ui/pages/bloc/productBloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductRepository productRepository;
  ProductBloc({required this.productRepository}) : super(ProductInitialState()) {

    on<FetchProductEvent>((event, emit)async{
      emit(ProductLoadingState());
      try{
        dynamic res= await productRepository.fetchProduct();
        print("Response from API: $res");
        if(res['status']){
          print(res);
          List<ProductModel>mList=ProductDataModel.fromJson(res).data??[];
          emit(ProductSuccessState(productList:mList));
        }else{
       emit(ProductErrorState(errMsg: res['message']));
        }

      }catch(e){
        emit(ProductErrorState(errMsg: e.toString()));
      }
    });

  }

}