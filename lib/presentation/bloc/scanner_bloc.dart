import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsday_test_task/domain/entities/product.dart';
import 'package:tsday_test_task/domain/repositories/product_repository.dart';

sealed class ScannerEvent {}

final class ScanBarcodeEvent extends ScannerEvent {
  final String? code;
  ScanBarcodeEvent(this.code);
}

final class ResetScannerEvent extends ScannerEvent {}

sealed class ScannerState {}

class ScannerInitial extends ScannerState {}

class ScannerLoading extends ScannerState {}

class ScannerLoaded extends ScannerState {
  final Product product;
  ScannerLoaded(this.product);
}

class ScannerError extends ScannerState {
  final String message;
  ScannerError(this.message);
}

class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  final ProductRepository repository;

  ScannerBloc(this.repository) : super(ScannerInitial()) {
    on<ScannerEvent>(
      (event, emit) => switch (event) {
        ScanBarcodeEvent() => _onScanBarcode(event, emit),
        ResetScannerEvent() => emit(ScannerInitial()),
      },
    );
  }

  Future<void> _onScanBarcode(ScanBarcodeEvent event, Emitter<ScannerState> emit) async {
    emit(ScannerLoading());
    try {
      final product = await repository.getProductByCode(event.code);
      emit(ScannerLoaded(product));
    } catch (e) {
      emit(ScannerError("Товар не найден или ошибка сети"));
    }
  }
}
