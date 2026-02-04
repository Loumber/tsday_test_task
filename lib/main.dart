import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsday_test_task/data/datasources/product_dao.dart';
import 'package:tsday_test_task/data/repositories/product_repository_impl.dart';
import 'package:tsday_test_task/presentation/bloc/scanner_bloc.dart';
import 'package:tsday_test_task/presentation/screens/scanner_screen.dart';


void main() {
  final productDao = ProductDao();
  final productRepository = ProductRepositoryImpl(productDao);

  runApp(
    BlocProvider(
      create: (context) => ScannerBloc(productRepository),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Barcode Scanner Test',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const ScannerScreen(), 
    );
  }
}