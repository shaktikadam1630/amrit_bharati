part of 'order_bloc.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderLoading extends OrderState {
  const OrderLoading();
}

class OrderTrackSuccess extends OrderState {
  final OrderModel order;

  const OrderTrackSuccess(this.order);

  @override
  List<Object?> get props => [order];
}

class OrderListSuccess extends OrderState {
  final List<OrderModel> orders;

  const OrderListSuccess(this.orders);

  @override
  List<Object?> get props => [orders];
}

class OrderFailure extends OrderState {
  final String message;

  const OrderFailure(this.message);

  @override
  List<Object?> get props => [message];
}
