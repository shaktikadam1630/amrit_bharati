import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_event.dart';
import 'product_state.dart';
import '../product_repository.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  ProductBloc(this.repository) : super(ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    try {
      final items = await repository.fetchProducts(
        categoryId: event.categoryId,
        searchQuery: event.searchQuery,
      );
      emit(ProductLoaded(items));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
