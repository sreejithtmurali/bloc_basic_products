import 'package:bloc/bloc.dart';
import 'package:bloc_basic_products/service/apiservice.dart';
import 'package:meta/meta.dart';

import '../../models/RespProducts.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc() : super(ProductsState.initial()) {
    Apiservice apiservice = Apiservice();

    on<Fetch>((event, emit) async {
      emit(state.copyWith(isloading: true));
      try {
        var newplist = await apiservice.fetchproduct()??[];
        // emit(ProductsState(plist: newplist, isloading: false,Errmsg: null));
        emit(state.copyWith(plist: newplist, isloading: false,ErrMsg:null));
      } catch (e) {
        emit(
         state.copyWith(isloading: false,ErrMsg: e.toString())
        );
      }
    });
  }
}
