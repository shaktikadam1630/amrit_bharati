import '../models/home_model.dart';

abstract class HomeRepository {
  Future<List<HomeModel>> fetchHomeItems();
}

class MockHomeRepository implements HomeRepository {
  @override
  Future<List<HomeModel>> fetchHomeItems() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.generate(
      6,
      (i) => HomeModel(
        id: 'item_$i',
        title: 'Item ${i + 1}',
        subtitle: 'Fresh & organic',
        imageUrl: '',
      ),
    );
  }
}
