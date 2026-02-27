import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/order_model.dart';
import '../order_repository.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository repository;

  OrderBloc({required this.repository}) : super(const OrderInitial()) {
    on<TrackCustomerOrderEvent>(_onTrackCustomerOrder);
    on<LoadCustomerOrdersEvent>(_onLoadCustomerOrders);
    on<LoadAllOrdersEvent>(_onLoadAllOrders);
  }

  Future<void> _onTrackCustomerOrder(
    TrackCustomerOrderEvent event,
    Emitter<OrderState> emit,
  ) async {
    emit(const OrderLoading());
    try {
      final order = await repository.trackOrder(
        orderNumber: event.orderNumber,
        email: event.email,
        password: event.password,
      );
      emit(OrderTrackSuccess(order));
    } catch (e) {
      emit(OrderFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onLoadCustomerOrders(
    LoadCustomerOrdersEvent event,
    Emitter<OrderState> emit,
  ) async {
    emit(const OrderLoading());
    try {
      final orders = await repository.fetchCustomerOrders(
        email: event.email,
        password: event.password,
      );
      emit(OrderListSuccess(orders));
    } catch (e) {
      emit(OrderFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onLoadAllOrders(
    LoadAllOrdersEvent event,
    Emitter<OrderState> emit,
  ) async {
    emit(const OrderLoading());
    try {
      final orders = await repository.fetchAllOrders(token: event.token);
      emit(OrderListSuccess(orders));
    } catch (e) {
      emit(OrderFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }
}
