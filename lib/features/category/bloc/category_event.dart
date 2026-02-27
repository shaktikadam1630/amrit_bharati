part of 'category_bloc.dart';

abstract class CategoryEvent {}

class LoadCategories extends CategoryEvent {}

class SelectCategory extends CategoryEvent {
  final Category category;
  SelectCategory(this.category);
}
