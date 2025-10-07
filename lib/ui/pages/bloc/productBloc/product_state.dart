import '../../../../models/product_model.dart';

abstract class ProductState{}

class ProductInitialState extends ProductState{}

class ProductLoadingState extends ProductState{}

class ProductSuccessState extends ProductState{
  List<ProductModel>productList;
  ProductSuccessState({required this.productList});
}

class ProductErrorState extends ProductState{
  String errMsg;
  ProductErrorState({required this.errMsg});
}
