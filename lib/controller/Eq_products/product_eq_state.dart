part of 'product_eq_bloc.dart';

class ProductEqState extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class ProductLoading extends ProductEqState{
  @override
  List<Object?> get props => [];
}
class ProductLoaded extends ProductEqState{
  List<Products>plist;
  ProductLoaded(this.plist);

  @override
  List<Object?> get props => [plist];
}
class ProductLoadingError extends ProductEqState{
  String ErrMsg;
  ProductLoadingError(this.ErrMsg);
  @override
  List<Object?> get props => [ErrMsg];
}