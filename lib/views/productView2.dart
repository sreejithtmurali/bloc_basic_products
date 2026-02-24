import 'package:bloc_basic_products/controller/Eq_products/product_eq_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Productview2 extends StatelessWidget {
  const Productview2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<ProductEqBloc, ProductEqState>(
        builder: (context, state) {
         if(state is ProductLoading){
           return Center(child: CircularProgressIndicator.adaptive(),);
         }
         if(state is ProductLoadingError){
           return Center(child: Text("${state.ErrMsg}"),);
         }
         if(state is ProductLoaded){
           if(state.plist.isEmpty){
             return Center(child: Text("No data"),);
           }
           return RefreshIndicator(
             onRefresh: () async {
               context.read<ProductEqBloc>().add(Load());
               return ;
             },
             child: ListView.builder(
               shrinkWrap: true,
               itemCount: state.plist?.length,
               itemBuilder: (BuildContext context, int index) {
                 return ListTile(
                   leading: CircleAvatar(backgroundImage: NetworkImage("${state.plist?[index].thumbnail}"),),
                   title: Text("${state.plist?[index].title}"),
                   subtitle: Text("${state.plist?[index].description}",maxLines: 1,),
                 );
               },),
           );
         }
         return Container();


        },
      ),
    );
  }
}
