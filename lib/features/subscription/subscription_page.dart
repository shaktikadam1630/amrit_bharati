import 'package:flutter/material.dart';

import '../../core/utils/snackbar_utils.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _productController = TextEditingController();
  final _sizesController = TextEditingController();
  final _additionalController = TextEditingController();

  String? _frequency;
  bool _submitting = false;
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _productController.dispose();
    _sizesController.dispose();
    _additionalController.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() => _autoValidate = AutovalidateMode.always);
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() => _submitting = true);

    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) {
        return;
      }

      SnackbarUtils.showSuccessSnackbar(
        context,
        message: 'Subscription request submitted',
      );
      _formKey.currentState!.reset();
      _frequency = null;
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _addressController.clear();
      _productController.clear();
      _sizesController.clear();
      _additionalController.clear();
      setState(() {
        _submitting = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final maxWidth = width > 900 ? 900.0 : (width > 700 ? 700.0 : width - 32);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscription'),
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Subscription Request',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Name *',
                          border: OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.next,
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter name';
                          }
                          if (v.trim().length < 2) {
                            return 'Enter a valid name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email *',
                          border: OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.next,
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter email';
                          }
                          final re = RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$");
                          if (!re.hasMatch(v.trim())) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Contact No *',
                          border: OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.next,
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter contact number';
                          }
                          final digits = v.replaceAll(RegExp(r'[^0-9]'), '');
                          if (digits.length < 7 || digits.length > 15) {
                            return 'Enter a valid phone';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _addressController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Address *',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter address';
                          }
                          if (v.trim().length < 6) {
                            return 'Enter a valid address';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _productController,
                        decoration: const InputDecoration(
                          labelText: 'Product Interest *',
                          border: OutlineInputBorder(),
                        ),
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter product interest';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _sizesController,
                        decoration: const InputDecoration(
                          labelText: 'Sizes *',
                          border: OutlineInputBorder(),
                        ),
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter sizes';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      DropdownButtonFormField<String>(
                        value: _frequency,
                        decoration: const InputDecoration(
                          labelText: 'Frequency *',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Weekly',
                            child: Text('Weekly'),
                          ),
                          DropdownMenuItem(
                            value: 'Bi-weekly',
                            child: Text('Bi-weekly'),
                          ),
                          DropdownMenuItem(
                            value: 'Monthly',
                            child: Text('Monthly'),
                          ),
                          DropdownMenuItem(
                            value: 'Quarterly',
                            child: Text('Quarterly'),
                          ),
                        ],
                        onChanged: (v) {
                          setState(() => _frequency = v);
                        },
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Please select frequency';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _additionalController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Additional Information *',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please add additional information';
                          }
                          if (v.trim().length < 6) {
                            return 'Please provide more details';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),

                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: _submitting ? null : _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepOrange,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 12,
                              ),
                            ),
                            child:
                                _submitting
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
                                    : const Text('Submit'),
                          ),
                          const SizedBox(width: 12),
                          OutlinedButton(
                            onPressed:
                                _submitting
                                    ? null
                                    : () {
                                      _formKey.currentState?.reset();
                                      _frequency = null;
                                      _nameController.clear();
                                      _emailController.clear();
                                      _phoneController.clear();
                                      _addressController.clear();
                                      _productController.clear();
                                      _sizesController.clear();
                                      _additionalController.clear();
                                      setState(() {});
                                    },
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
