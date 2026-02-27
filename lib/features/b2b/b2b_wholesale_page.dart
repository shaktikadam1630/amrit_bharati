import 'package:flutter/material.dart';

import '../../core/utils/snackbar_utils.dart';

class B2BWholesalePage extends StatefulWidget {
  const B2BWholesalePage({super.key});

  @override
  State<B2BWholesalePage> createState() => _B2BWholesalePageState();
}

class _B2BWholesalePageState extends State<B2BWholesalePage> {
  final _formKey = GlobalKey<FormState>();
  final _businessName = TextEditingController();
  final _contactPerson = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _businessType = TextEditingController();
  final _productInterest = TextEditingController();
  final _monthlyQty = TextEditingController();
  final _additional = TextEditingController();

  bool _submitting = false;
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;

  @override
  void dispose() {
    _businessName.dispose();
    _contactPerson.dispose();
    _email.dispose();
    _phone.dispose();
    _address.dispose();
    _businessType.dispose();
    _productInterest.dispose();
    _monthlyQty.dispose();
    _additional.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() => _autoValidate = AutovalidateMode.always);
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() => _submitting = true);

    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      SnackbarUtils.showSuccessSnackbar(
        context,
        message: 'B2B enquiry submitted — we will contact you',
      );
      _formKey.currentState!.reset();
      _businessName.clear();
      _contactPerson.clear();
      _email.clear();
      _phone.clear();
      _address.clear();
      _businessType.clear();
      _productInterest.clear();
      _monthlyQty.clear();
      _additional.clear();
      setState(() => _submitting = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final maxWidth = width > 900 ? 900.0 : (width > 700 ? 700.0 : width - 32);

    return Scaffold(
      appBar: AppBar(
        title: const Text('B2B & Wholesale'),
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
                        'B2B & Wholesale Enquiry',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _businessName,
                        decoration: const InputDecoration(
                          labelText: 'Business Name *',
                          border: OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.next,
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter business name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _contactPerson,
                        decoration: const InputDecoration(
                          labelText: 'Contact Person *',
                          border: OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.next,
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter contact person';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _email,
                        decoration: const InputDecoration(
                          labelText: 'Email Address *',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.emailAddress,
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
                        controller: _phone,
                        decoration: const InputDecoration(
                          labelText: 'Contact No *',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.phone,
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
                        controller: _address,
                        decoration: const InputDecoration(
                          labelText: 'Address *',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                        maxLines: 4,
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
                        controller: _businessType,
                        decoration: const InputDecoration(
                          labelText: 'Business Type *',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                        maxLines: 3,
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter business type';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _productInterest,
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
                        controller: _monthlyQty,
                        decoration: const InputDecoration(
                          labelText: 'Monthly Quantity Requirements *',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter expected monthly quantity';
                          }
                          final digits = v.replaceAll(RegExp(r'[^0-9]'), '');
                          if (digits.isEmpty) return 'Enter a valid number';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _additional,
                        decoration: const InputDecoration(
                          labelText: 'Additional Information *',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                        maxLines: 4,
                        autovalidateMode: _autoValidate,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please provide additional information';
                          }
                          if (v.trim().length < 6) {
                            return 'Please provide more detail';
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
                                    : const Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 10,
                                      ),
                                      child: Text('Submit'),
                                    ),
                          ),
                          const SizedBox(width: 12),
                          OutlinedButton(
                            onPressed:
                                _submitting
                                    ? null
                                    : () {
                                      _formKey.currentState?.reset();
                                      _businessName.clear();
                                      _contactPerson.clear();
                                      _email.clear();
                                      _phone.clear();
                                      _address.clear();
                                      _businessType.clear();
                                      _productInterest.clear();
                                      _monthlyQty.clear();
                                      _additional.clear();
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
