import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class EditAddressPage extends StatefulWidget {
  final Map<String, String> initialValues;

  const EditAddressPage({super.key, required this.initialValues});

  @override
  State<EditAddressPage> createState() => _EditAddressPageState();
}

class _EditAddressPageState extends State<EditAddressPage> {
  final _formKey = GlobalKey<FormState>();

  final _billingStreet1Controller = TextEditingController();
  final _billingStreet2Controller = TextEditingController();
  final _billingCityController = TextEditingController();
  final _billingZipController = TextEditingController();

  final _shippingStreet1Controller = TextEditingController();
  final _shippingStreet2Controller = TextEditingController();
  final _shippingCityController = TextEditingController();
  final _shippingZipController = TextEditingController();

  static const List<String> _indiaStatesAndUts = [
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Assam',
    'Bihar',
    'Chhattisgarh',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jharkhand',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Punjab',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
    'Andaman and Nicobar Islands',
    'Chandigarh',
    'Dadra and Nagar Haveli and Daman and Diu',
    'Delhi',
    'Jammu and Kashmir',
    'Ladakh',
    'Lakshadweep',
    'Puducherry',
  ];

  String _billingState = 'Maharashtra';
  String _shippingState = 'Maharashtra';

  @override
  void initState() {
    super.initState();

    _billingStreet1Controller.text =
        widget.initialValues['billingStreet1'] ?? '';
    _billingStreet2Controller.text =
        widget.initialValues['billingStreet2'] ?? '';
    _billingCityController.text = widget.initialValues['billingCity'] ?? '';
    _billingZipController.text = widget.initialValues['billingZip'] ?? '';

    _shippingStreet1Controller.text =
        widget.initialValues['shippingStreet1'] ?? '';
    _shippingStreet2Controller.text =
        widget.initialValues['shippingStreet2'] ?? '';
    _shippingCityController.text = widget.initialValues['shippingCity'] ?? '';
    _shippingZipController.text = widget.initialValues['shippingZip'] ?? '';

    final billingState = (widget.initialValues['billingState'] ?? '').trim();
    final shippingState = (widget.initialValues['shippingState'] ?? '').trim();

    if (_indiaStatesAndUts.contains(billingState)) {
      _billingState = billingState;
    }
    if (_indiaStatesAndUts.contains(shippingState)) {
      _shippingState = shippingState;
    }
  }

  @override
  void dispose() {
    _billingStreet1Controller.dispose();
    _billingStreet2Controller.dispose();
    _billingCityController.dispose();
    _billingZipController.dispose();
    _shippingStreet1Controller.dispose();
    _shippingStreet2Controller.dispose();
    _shippingCityController.dispose();
    _shippingZipController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  String? _zipValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Zip/Postal code is required';
    }
    if (!RegExp(r'^\d{6}$').hasMatch(value.trim())) {
      return 'Enter valid 6-digit pincode';
    }
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.of(context).pop({
      'billingStreet1': _billingStreet1Controller.text.trim(),
      'billingStreet2': _billingStreet2Controller.text.trim(),
      'billingCountry': 'India',
      'billingState': _billingState,
      'billingCity': _billingCityController.text.trim(),
      'billingZip': _billingZipController.text.trim(),
      'shippingStreet1': _shippingStreet1Controller.text.trim(),
      'shippingStreet2': _shippingStreet2Controller.text.trim(),
      'shippingCountry': 'India',
      'shippingState': _shippingState,
      'shippingCity': _shippingCityController.text.trim(),
      'shippingZip': _shippingZipController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final inputTheme = Theme.of(context).inputDecorationTheme.copyWith(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: AppTheme.primaryOrange),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: AppTheme.errorRed),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: AppTheme.errorRed),
      ),
    );

    return Scaffold(
      backgroundColor: AppTheme.pageBg,
      appBar: AppBar(title: const Text('Edit Addresses')),
      body: Theme(
        data: Theme.of(context).copyWith(inputDecorationTheme: inputTheme),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _sectionCard(
                  title: 'Billing Address',
                  children: _addressFields(
                    street1Controller: _billingStreet1Controller,
                    street2Controller: _billingStreet2Controller,
                    stateValue: _billingState,
                    onStateChanged: (value) {
                      if (value == null) return;
                      setState(() => _billingState = value);
                    },
                    cityController: _billingCityController,
                    zipController: _billingZipController,
                  ),
                ),
                const SizedBox(height: 12),
                _sectionCard(
                  title: 'Shipping Address',
                  children: _addressFields(
                    street1Controller: _shippingStreet1Controller,
                    street2Controller: _shippingStreet2Controller,
                    stateValue: _shippingState,
                    onStateChanged: (value) {
                      if (value == null) return;
                      setState(() => _shippingState = value);
                    },
                    cityController: _shippingCityController,
                    zipController: _shippingZipController,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _save,
                    child: const Text('Save Address'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: AppTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 8),
          const Divider(height: 1),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  List<Widget> _addressFields({
    required TextEditingController street1Controller,
    required TextEditingController street2Controller,
    required String stateValue,
    required ValueChanged<String?> onStateChanged,
    required TextEditingController cityController,
    required TextEditingController zipController,
  }) {
    return [
      TextFormField(
        initialValue: 'India',
        readOnly: true,
        decoration: const InputDecoration(labelText: 'Country *'),
      ),
      const SizedBox(height: 10),
      TextFormField(
        controller: street1Controller,
        validator: (value) => _requiredValidator(value, 'Street Address'),
        decoration: const InputDecoration(labelText: 'Street Address *'),
      ),
      const SizedBox(height: 10),
      TextFormField(
        controller: street2Controller,
        decoration: const InputDecoration(labelText: 'Street Address Line 2'),
      ),
      const SizedBox(height: 10),
      DropdownButtonFormField<String>(
        value: stateValue,
        isExpanded: true,
        decoration: const InputDecoration(labelText: 'State/Province *'),
        items:
            _indiaStatesAndUts
                .map(
                  (stateName) => DropdownMenuItem(
                    value: stateName,
                    child: Text(stateName, overflow: TextOverflow.ellipsis),
                  ),
                )
                .toList(),
        onChanged: onStateChanged,
      ),
      const SizedBox(height: 10),
      TextFormField(
        controller: cityController,
        validator: (value) => _requiredValidator(value, 'City'),
        decoration: const InputDecoration(labelText: 'City *'),
      ),
      const SizedBox(height: 10),
      TextFormField(
        controller: zipController,
        keyboardType: TextInputType.number,
        validator: _zipValidator,
        decoration: const InputDecoration(labelText: 'Zip/Postal Code *'),
      ),
    ];
  }
}
