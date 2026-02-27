import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/category_repository.dart';
import '../models/category_model.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository repository;

  CategoryBloc({required this.repository}) : super(CategoryInitial()) {
    on<LoadCategories>(_onLoad);
  }

  Future<void> _onLoad(
    LoadCategories event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      final cats = await repository.fetchCategories();
      emit(CategoryLoaded(cats));
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}
