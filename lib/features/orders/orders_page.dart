import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../order/bloc/order_bloc.dart';
import '../order/order_repository.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) =>
              OrderBloc(repository: OrderRepository())
                ..add(const LoadCustomerOrdersEvent()),
      child: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          if (state is OrderLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is OrderFailure) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.receipt_long,
                      size: 56,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.black87),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context.read<OrderBloc>().add(
                          const LoadCustomerOrdersEvent(),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is OrderListSuccess) {
            if (state.orders.isEmpty) {
              return const Center(
                child: Text('No orders found for this customer.'),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(14),
              itemCount: state.orders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final order = state.orders[index];
                final orderNumber =
                    order.incrementId.isNotEmpty ? order.incrementId : order.id;

                return Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order #$orderNumber',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text('Status: ${order.status}'),
                        Text(
                          'Total: ${order.currencyCode} ${order.grandTotal.toStringAsFixed(2)}',
                        ),
                        Text('Items: ${order.itemCount}'),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: Image.asset(
                    'lib/assets/images/order.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Orders', style: TextStyle(fontSize: 22)),
              ],
            ),
          );
        },
      ),
    );
  }
}
