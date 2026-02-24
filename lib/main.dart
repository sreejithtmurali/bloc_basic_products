import 'package:bloc_basic_products/controller/Eq_products/product_eq_bloc.dart';
import 'package:bloc_basic_products/controller/products/products_bloc.dart';
import 'package:bloc_basic_products/views/ProductView.dart';
import 'package:bloc_basic_products/views/productView2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ProductsBloc>(
          create: (BuildContext context) => ProductsBloc()..add(Fetch()),
        ),
        BlocProvider<ProductEqBloc>(
          create: (BuildContext context) => ProductEqBloc()..add(Load()),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
    home: Productview2(),);
  }
}
