import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsday_test_task/domain/entities/product.dart';
import 'package:tsday_test_task/presentation/bloc/scanner_bloc.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Сканер товаров')),
      body: SafeArea(
        child: BlocBuilder<ScannerBloc, ScannerState>(
          builder: (context, state) {
            return switch (state) {
              ScannerLoading() => const Center(child: CircularProgressIndicator()),
              ScannerLoaded(product: var p) => ProductInfo(product: p),
              ScannerError(message: var msg) => Center(child: Text(msg)),
              ScannerInitial() => const Center(child: Text('Нажмите кнопку для сканирования')),
            };
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<ScannerBloc>().add(ScanBarcodeEvent(null)),
        child: Icon(Icons.qr_code_scanner),
      ),
    );
  }
}

class ProductInfo extends StatelessWidget {
  final Product product;
  const ProductInfo({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          product.imageUrl,
          height: 200,
          width: double.infinity,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              height: 200,
              color: Colors.grey[200],
              child: Center(
                child: CircularProgressIndicator(
                  value:
                      loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null,
                ),
              ),
            );
          },
          errorBuilder:
              (context, error, stackTrace) =>
                  Container(height: 200, color: Colors.grey[300], child: const Icon(Icons.broken_image, size: 50)),
        ),
        Text(product.name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Код: ${product.code}'),
        Divider(),
        if (product.stock.isEmpty) const Text('Нет в наличии') else ...product.formattedStock.map((text) => Text(text)),
      ],
    );
  }
}
