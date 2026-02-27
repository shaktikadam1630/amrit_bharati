import 'package:AmritBharati/features/home/data/repositories/home_repository.dart';

import 'package:bloc/bloc.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;

  HomeBloc({required this.repository}) : super(HomeInitial()) {
    on<LoadHomeEvent>(_onLoad);
    on<RefreshHomeEvent>(_onRefresh);
  }

  Future<void> _onLoad(LoadHomeEvent event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final items = await repository.fetchHomeItems();
      emit(HomeLoaded(items));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onRefresh(RefreshHomeEvent event, Emitter<HomeState> emit) async {
    try {
      final items = await repository.fetchHomeItems();
      emit(HomeLoaded(items));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
