part of 'products_bloc.dart';

class ProductsState {
  List<Products>?plist;
 bool isloading;
  String? Errmsg;
  ProductsState({required this.plist,required this.isloading, this.Errmsg});


}

final class ProductsInitial extends ProductsState {
  ProductsInitial({required super.plist, required super.isloading});

}
