part of 'order_bloc.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

class TrackCustomerOrderEvent extends OrderEvent {
  final String orderNumber;
  final String? email;
  final String? password;

  const TrackCustomerOrderEvent({
    required this.orderNumber,
    this.email,
    this.password,
  });

  @override
  List<Object?> get props => [orderNumber, email, password];
}

class LoadCustomerOrdersEvent extends OrderEvent {
  final String? email;
  final String? password;

  const LoadCustomerOrdersEvent({this.email, this.password});

  @override
  List<Object?> get props => [email, password];
}

class LoadAllOrdersEvent extends OrderEvent {
  final String? token;

  const LoadAllOrdersEvent({this.token});

  @override
  List<Object?> get props => [token];
}
