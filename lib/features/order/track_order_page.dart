import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/snackbar_utils.dart';
import 'bloc/order_bloc.dart';
import 'order_repository.dart';

class TrackOrderPage extends StatefulWidget {
  const TrackOrderPage({super.key});

  @override
  State<TrackOrderPage> createState() => _TrackOrderPageState();
}

class _TrackOrderPageState extends State<TrackOrderPage> {
  final _formKey = GlobalKey<FormState>();
  final _orderController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hasLoginToken = false;
  bool _checkingToken = true;

  @override
  void initState() {
    super.initState();
    _checkToken();
  }

  Future<void> _checkToken() async {
    final hasToken = await OrderRepository().hasCustomerToken();
    if (!mounted) return;
    setState(() {
      _hasLoginToken = hasToken;
      _checkingToken = false;
    });
  }

  @override
  void dispose() {
    _orderController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _track() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (!_hasLoginToken && (email.isEmpty || password.isEmpty)) {
      SnackbarUtils.showErrorSnackbar(
        context,
        message: 'Please enter customer email and password',
      );
      return;
    }

    context.read<OrderBloc>().add(
      TrackCustomerOrderEvent(
        orderNumber: _orderController.text.trim(),
        email: email.isEmpty ? null : email,
        password: password.isEmpty ? null : password,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final maxWidth = width > 900 ? 900.0 : (width > 700 ? 700.0 : width - 32);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Order'),
        backgroundColor: Colors.deepOrange,
      ),
      body: BlocConsumer<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state is OrderFailure) {
            SnackbarUtils.showErrorSnackbar(context, message: state.message);
          } else if (state is OrderTrackSuccess) {
            SnackbarUtils.showSuccessSnackbar(
              context,
              message: 'Order ${state.order.incrementId} found',
            );
          }
        },
        builder: (context, state) {
          if (_checkingToken) {
            return const Center(child: CircularProgressIndicator());
          }

          final submitting = state is OrderLoading;
          final trackedOrder = state is OrderTrackSuccess ? state.order : null;

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Card(
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Track Order',
                            style: Theme.of(
                              context,
                            ).textTheme.titleLarge?.copyWith(
                              fontSize: 32,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 18),

                          TextFormField(
                            controller: _orderController,
                            decoration: const InputDecoration(
                              labelText: 'Order Number',
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Please enter order number';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),

                          if (_hasLoginToken) ...[
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                border: Border.all(
                                  color: Colors.green.shade200,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Using logged-in customer token to fetch orders',
                                style: TextStyle(color: Colors.green),
                              ),
                            ),
                          ] else ...[
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: 'Customer Email',
                                border: OutlineInputBorder(),
                              ),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'Please enter customer email';
                                }
                                final re = RegExp(
                                  r"^[^@\s]+@[^@\s]+\.[^@\s]+$",
                                );
                                if (!re.hasMatch(v.trim())) {
                                  return 'Enter a valid email';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                labelText: 'Customer Password',
                                border: OutlineInputBorder(),
                              ),
                              validator: (v) {
                                if (v == null || v.trim().isEmpty) {
                                  return 'Please enter customer password';
                                }
                                return null;
                              },
                            ),
                          ],

                          const SizedBox(height: 18),
                          SizedBox(
                            width: 160,
                            child: ElevatedButton(
                              onPressed: submitting ? null : _track,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                child:
                                    submitting
                                        ? const SizedBox(
                                          height: 16,
                                          width: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                  Colors.white,
                                                ),
                                          ),
                                        )
                                        : const Text('Track Order'),
                              ),
                            ),
                          ),

                          if (trackedOrder != null) ...[
                            const SizedBox(height: 20),
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey.shade300),
                                color: Colors.orange.shade50,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Order #${trackedOrder.incrementId.isEmpty ? trackedOrder.id : trackedOrder.incrementId}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text('Status: ${trackedOrder.status}'),
                                  Text(
                                    'Amount: ${trackedOrder.currencyCode} ${trackedOrder.grandTotal.toStringAsFixed(2)}',
                                  ),
                                  Text('Items: ${trackedOrder.itemCount}'),
                                  if (trackedOrder.createdAt != null)
                                    Text('Created: ${trackedOrder.createdAt}'),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
