abstract class ProductEvent {}

class LoadProducts extends ProductEvent {
  final String? categoryId;
  final String? searchQuery;
  LoadProducts({this.categoryId, this.searchQuery});
}

class RefreshProducts extends ProductEvent {}
