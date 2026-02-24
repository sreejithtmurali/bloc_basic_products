import 'package:bloc/bloc.dart';
import 'package:bloc_basic_products/service/apiservice.dart';
import 'package:meta/meta.dart';

import '../../models/RespProducts.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc() : super(ProductsInitial(plist: [], isloading: false)) {
    Apiservice apiservice = Apiservice();

    on<Fetch>((event, emit) async {
      emit(ProductsState(plist: state.plist, isloading: true,Errmsg: null));
      try {
        var newplist = await apiservice.fetchproduct()??[];
        emit(ProductsState(plist: newplist, isloading: false,Errmsg: null));
      } catch (e) {
        emit(
          ProductsState(
            plist: state.plist,
            isloading: false,
            Errmsg: "Error Fetching Products",
          ),
        );
      }
    });
  }
}
