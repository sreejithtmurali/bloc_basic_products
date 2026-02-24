import 'package:bloc_basic_products/controller/products/products_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Productview extends StatelessWidget {
  const Productview({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
         if(state.isloading){
           return Center(child: CircularProgressIndicator.adaptive(),);
         }
        else if(state.plist?.length==0){
          return Center(child: Text("No Data"),);

         }
        else if(state.Errmsg!=null){
           return Center(child: Text("${state.Errmsg}"),);
         }
        else{
          return RefreshIndicator(
            onRefresh: () async {
               context.read<ProductsBloc>().add(Fetch());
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
        },
      ),
    );
  }
}
