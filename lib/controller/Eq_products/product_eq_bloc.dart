import 'package:bloc/bloc.dart';
import 'package:bloc_basic_products/controller/products/products_bloc.dart';
import 'package:bloc_basic_products/service/apiservice.dart';
import 'package:equatable/equatable.dart';

import '../../models/RespProducts.dart';

part 'product_eq_event.dart';
part 'product_eq_state.dart';

class ProductEqBloc extends Bloc<ProductEqEvent, ProductEqState> {
  ProductEqBloc() : super(ProductLoading()) {

    Apiservice apiservice=Apiservice();
    on<Load>((event, emit) async {
      emit(ProductLoading());
      try{
        var list=await apiservice.fetchproduct();
        emit(ProductLoaded(list!));
      }
      catch(e){
        emit(ProductLoadingError(e.toString()));
      }
    });


  }
}
