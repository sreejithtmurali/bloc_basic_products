part of 'products_bloc.dart';

class ProductsState {
  List<Products>?plist;
 bool isloading;
  String? Errmsg;
  ProductsState({required this.plist,required this.isloading, this.Errmsg});


  ProductsState copyWith({ List<Products>? plist, bool ?isloading,String? ErrMsg}){
    return ProductsState(plist: plist??this.plist,
        isloading: isloading??this.isloading,
      Errmsg: ErrMsg??this.Errmsg
    );
  }

  factory ProductsState.initial(){
    return ProductsState(plist: [], isloading: false,Errmsg: null);
  }

}
//
// final class ProductsInitial extends ProductsState {
//   ProductsInitial({required super.plist, required super.isloading});
//
// }
