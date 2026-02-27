import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/snackbar_utils.dart';
import '../../data/services/token_storage_service.dart';
import '../../global/global_variables.dart';
import 'edit_address_page.dart';
import 'edit_personal_info_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _billingStreet1Controller = TextEditingController();
  final _billingStreet2Controller = TextEditingController();
  final _billingCountryController = TextEditingController();
  final _billingStateController = TextEditingController();
  final _billingCityController = TextEditingController();
  final _billingZipController = TextEditingController();

  final _shippingStreet1Controller = TextEditingController();
  final _shippingStreet2Controller = TextEditingController();
  final _shippingCountryController = TextEditingController();
  final _shippingStateController = TextEditingController();
  final _shippingCityController = TextEditingController();
  final _shippingZipController = TextEditingController();

  bool _isLoading = false;
  bool _isGuestUser = true;
  bool _isCheckingAuth = true;

  static const _kProfileNameKey = 'profile_name';
  static const _kProfileEmailKey = 'profile_email';
  static const _kProfilePhoneKey = 'profile_phone';
  static const _kBillingStreet1Key = 'billing_street_1';
  static const _kBillingStreet2Key = 'billing_street_2';
  static const _kBillingCountryKey = 'billing_country';
  static const _kBillingStateKey = 'billing_state';
  static const _kBillingCityKey = 'billing_city';
  static const _kBillingZipKey = 'billing_zip';
  static const _kShippingStreet1Key = 'shipping_street_1';
  static const _kShippingStreet2Key = 'shipping_street_2';
  static const _kShippingCountryKey = 'shipping_country';
  static const _kShippingStateKey = 'shipping_state';
  static const _kShippingCityKey = 'shipping_city';
  static const _kShippingZipKey = 'shipping_zip';

  @override
  void initState() {
    super.initState();
    _initializeProfile();
  }

  Future<void> _initializeProfile() async {
    final tokenFromStorage = await TokenStorageService().getToken();
    final preferences = await SharedPreferences.getInstance();
    final tokenFromPrefs = preferences.getString('auth_token');
    final activeToken =
        (tokenFromStorage != null && tokenFromStorage.isNotEmpty)
            ? tokenFromStorage
            : tokenFromPrefs;

    final isGuest = activeToken == null || activeToken.isEmpty;

    if (!mounted) {
      return;
    }

    setState(() {
      _isGuestUser = isGuest;
      _isCheckingAuth = false;
    });

    if (!isGuest) {
      await _loadLocalProfile();
      await _fetchRemoteProfile();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _billingStreet1Controller.dispose();
    _billingStreet2Controller.dispose();
    _billingCountryController.dispose();
    _billingStateController.dispose();
    _billingCityController.dispose();
    _billingZipController.dispose();
    _shippingStreet1Controller.dispose();
    _shippingStreet2Controller.dispose();
    _shippingCountryController.dispose();
    _shippingStateController.dispose();
    _shippingCityController.dispose();
    _shippingZipController.dispose();
    super.dispose();
  }

  Future<void> _loadLocalProfile() async {
    final preferences = await SharedPreferences.getInstance();
    _nameController.text = preferences.getString(_kProfileNameKey) ?? '';
    _emailController.text = preferences.getString(_kProfileEmailKey) ?? '';
    _phoneController.text = preferences.getString(_kProfilePhoneKey) ?? '';
    _billingStreet1Controller.text =
        preferences.getString(_kBillingStreet1Key) ?? '';
    _billingStreet2Controller.text =
        preferences.getString(_kBillingStreet2Key) ?? '';
    _billingCountryController.text =
        preferences.getString(_kBillingCountryKey) ?? 'India';
    _billingStateController.text =
        preferences.getString(_kBillingStateKey) ?? '';
    _billingCityController.text = preferences.getString(_kBillingCityKey) ?? '';
    _billingZipController.text = preferences.getString(_kBillingZipKey) ?? '';

    _shippingStreet1Controller.text =
        preferences.getString(_kShippingStreet1Key) ?? '';
    _shippingStreet2Controller.text =
        preferences.getString(_kShippingStreet2Key) ?? '';
    _shippingCountryController.text =
        preferences.getString(_kShippingCountryKey) ?? 'India';
    _shippingStateController.text =
        preferences.getString(_kShippingStateKey) ?? '';
    _shippingCityController.text =
        preferences.getString(_kShippingCityKey) ?? '';
    _shippingZipController.text = preferences.getString(_kShippingZipKey) ?? '';
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _saveLocalProfile() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_kProfileNameKey, _nameController.text.trim());
    await preferences.setString(
      _kProfileEmailKey,
      _emailController.text.trim(),
    );
    await preferences.setString(
      _kProfilePhoneKey,
      _phoneController.text.trim(),
    );
    await preferences.setString(
      _kBillingStreet1Key,
      _billingStreet1Controller.text.trim(),
    );
    await preferences.setString(
      _kBillingStreet2Key,
      _billingStreet2Controller.text.trim(),
    );
    await preferences.setString(
      _kBillingCountryKey,
      _billingCountryController.text.trim(),
    );
    await preferences.setString(
      _kBillingStateKey,
      _billingStateController.text.trim(),
    );
    await preferences.setString(
      _kBillingCityKey,
      _billingCityController.text.trim(),
    );
    await preferences.setString(
      _kBillingZipKey,
      _billingZipController.text.trim(),
    );
    await preferences.setString(
      _kShippingStreet1Key,
      _shippingStreet1Controller.text.trim(),
    );
    await preferences.setString(
      _kShippingStreet2Key,
      _shippingStreet2Controller.text.trim(),
    );
    await preferences.setString(
      _kShippingCountryKey,
      _shippingCountryController.text.trim(),
    );
    await preferences.setString(
      _kShippingStateKey,
      _shippingStateController.text.trim(),
    );
    await preferences.setString(
      _kShippingCityKey,
      _shippingCityController.text.trim(),
    );
    await preferences.setString(
      _kShippingZipKey,
      _shippingZipController.text.trim(),
    );
  }

  Future<void> _fetchRemoteProfile() async {
    try {
      setState(() => _isLoading = true);

      var token = await TokenStorageService().getToken();
      if (token == null || token.isEmpty) {
        final preferences = await SharedPreferences.getInstance();
        token = preferences.getString('auth_token');
      }
      if (token == null || token.isEmpty) {
        return;
      }

      final response = await http.get(
        Uri.parse('$BaseUrl/rest/V1/customers/me'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode != 200) {
        return;
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final firstName = (data['firstname'] as String?) ?? '';
      final lastName = (data['lastname'] as String?) ?? '';
      final email = (data['email'] as String?) ?? '';
      final addresses = (data['addresses'] as List<dynamic>?) ?? const [];

      var phone = '';
      Map<String, dynamic>? billingAddress;
      Map<String, dynamic>? shippingAddress;

      if (addresses.isNotEmpty) {
        Map<String, dynamic>? defaultBilling;
        Map<String, dynamic>? defaultShipping;

        for (final entry in addresses) {
          if (entry is! Map<String, dynamic>) {
            continue;
          }
          final isBilling = entry['default_billing'] == true;
          final isShipping = entry['default_shipping'] == true;

          if (defaultBilling == null && isBilling) {
            defaultBilling = entry;
          }
          if (defaultShipping == null && isShipping) {
            defaultShipping = entry;
          }
        }

        final fallbackAddress = addresses.first as Map<String, dynamic>;
        final billingSource = defaultBilling ?? fallbackAddress;
        final shippingSource =
            defaultShipping ?? defaultBilling ?? fallbackAddress;

        phone =
            (billingSource['telephone'] as String?) ??
            (shippingSource['telephone'] as String?) ??
            '';

        billingAddress = billingSource;
        shippingAddress = shippingSource;
      }

      _nameController.text = '$firstName $lastName'.trim();
      _emailController.text = email;
      if (phone.isNotEmpty) {
        _phoneController.text = phone;
      }
      if (billingAddress != null) {
        _fillAddressControllers(
          address: billingAddress,
          street1: _billingStreet1Controller,
          street2: _billingStreet2Controller,
          country: _billingCountryController,
          state: _billingStateController,
          city: _billingCityController,
          zip: _billingZipController,
        );
      }
      if (shippingAddress != null) {
        _fillAddressControllers(
          address: shippingAddress,
          street1: _shippingStreet1Controller,
          street2: _shippingStreet2Controller,
          country: _shippingCountryController,
          state: _shippingStateController,
          city: _shippingCityController,
          zip: _shippingZipController,
        );
      }

      await _saveLocalProfile();
      if (mounted) {
        setState(() {});
      }
    } catch (_) {
      if (mounted) {
        SnackbarUtils.showErrorSnackbar(
          context,
          message: 'Unable to refresh profile from server',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String get _displayName {
    final name = _nameController.text.trim();
    return name.isNotEmpty ? name : 'Guest User';
  }

  void _fillAddressControllers({
    required Map<String, dynamic> address,
    required TextEditingController street1,
    required TextEditingController street2,
    required TextEditingController country,
    required TextEditingController state,
    required TextEditingController city,
    required TextEditingController zip,
  }) {
    final streets = (address['street'] as List<dynamic>?) ?? const [];
    street1.text = streets.isNotEmpty ? streets.first.toString() : '';
    street2.text = streets.length > 1 ? streets[1].toString() : '';
    country.text =
        (address['country_id'] as String?)?.trim().isNotEmpty == true
            ? (address['country_id'] as String)
            : 'India';
    final regionData = address['region'];
    state.text =
        regionData is Map<String, dynamic>
            ? ((regionData['region'] as String?) ?? '')
            : (regionData?.toString() ?? '');
    city.text = (address['city'] as String?) ?? '';
    zip.text = (address['postcode'] as String?) ?? '';
  }

  Future<void> _openEditPersonalInfoPage() async {
    final result = await Navigator.of(context).push<Map<String, String>>(
      MaterialPageRoute(
        builder:
            (_) => EditPersonalInfoPage(
              initialValues: {
                'name': _nameController.text,
                'email': _emailController.text,
                'phone': _phoneController.text,
              },
            ),
      ),
    );

    if (result == null) {
      return;
    }

    setState(() {
      _nameController.text = result['name'] ?? '';
      _emailController.text = result['email'] ?? '';
      _phoneController.text = result['phone'] ?? '';
    });

    await _saveLocalProfile();
    if (mounted) {
      SnackbarUtils.showSuccessSnackbar(
        context,
        message: 'Personal information updated successfully',
      );
    }
  }

  Future<void> _openEditAddressPage() async {
    final result = await Navigator.of(context).push<Map<String, String>>(
      MaterialPageRoute(
        builder:
            (_) => EditAddressPage(
              initialValues: {
                'billingStreet1': _billingStreet1Controller.text,
                'billingStreet2': _billingStreet2Controller.text,
                'billingCountry': _billingCountryController.text,
                'billingState': _billingStateController.text,
                'billingCity': _billingCityController.text,
                'billingZip': _billingZipController.text,
                'shippingStreet1': _shippingStreet1Controller.text,
                'shippingStreet2': _shippingStreet2Controller.text,
                'shippingCountry': _shippingCountryController.text,
                'shippingState': _shippingStateController.text,
                'shippingCity': _shippingCityController.text,
                'shippingZip': _shippingZipController.text,
              },
            ),
      ),
    );

    if (result == null) {
      return;
    }

    setState(() {
      _billingStreet1Controller.text = result['billingStreet1'] ?? '';
      _billingStreet2Controller.text = result['billingStreet2'] ?? '';
      _billingCountryController.text = result['billingCountry'] ?? '';
      _billingStateController.text = result['billingState'] ?? '';
      _billingCityController.text = result['billingCity'] ?? '';
      _billingZipController.text = result['billingZip'] ?? '';

      _shippingStreet1Controller.text = result['shippingStreet1'] ?? '';
      _shippingStreet2Controller.text = result['shippingStreet2'] ?? '';
      _shippingCountryController.text = result['shippingCountry'] ?? '';
      _shippingStateController.text = result['shippingState'] ?? '';
      _shippingCityController.text = result['shippingCity'] ?? '';
      _shippingZipController.text = result['shippingZip'] ?? '';
    });

    await _saveLocalProfile();
    if (mounted) {
      SnackbarUtils.showSuccessSnackbar(
        context,
        message: 'Addresses updated successfully',
      );
    }
  }

  Future<void> _logout() async {
    try {
      await TokenStorageService().clearToken();
      final preferences = await SharedPreferences.getInstance();
      await preferences.remove('auth_token');
      await preferences.remove(_kProfileNameKey);
      await preferences.remove(_kProfileEmailKey);
      await preferences.remove(_kProfilePhoneKey);
      await preferences.remove(_kBillingStreet1Key);
      await preferences.remove(_kBillingStreet2Key);
      await preferences.remove(_kBillingCountryKey);
      await preferences.remove(_kBillingStateKey);
      await preferences.remove(_kBillingCityKey);
      await preferences.remove(_kBillingZipKey);
      await preferences.remove(_kShippingStreet1Key);
      await preferences.remove(_kShippingStreet2Key);
      await preferences.remove(_kShippingCountryKey);
      await preferences.remove(_kShippingStateKey);
      await preferences.remove(_kShippingCityKey);
      await preferences.remove(_kShippingZipKey);
    } catch (_) {
      if (mounted) {
        SnackbarUtils.showErrorSnackbar(
          context,
          message: 'Unable to logout. Please try again.',
        );
      }
      return;
    }

    if (!mounted) {
      return;
    }

    Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isCheckingAuth) {
      return Scaffold(
        backgroundColor: AppTheme.pageBg,
        appBar: AppBar(title: const Text('My Profile')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_isGuestUser) {
      return Scaffold(
        backgroundColor: AppTheme.pageBg,
        appBar: AppBar(title: const Text('My Profile')),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppTheme.softShadow,
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 44,
                      color: AppTheme.primaryOrange,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Login first to view your profile',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'You can edit personal information, addresses and order settings after login.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.normalText),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed:
                            () => Navigator.of(context).pushNamed('/login'),
                        child: const Text('Login First'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.pageBg,
      appBar: AppBar(title: const Text('My Profile')),
      body: RefreshIndicator(
        onRefresh: _fetchRemoteProfile,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: [
              _buildHeaderCard(),
              const SizedBox(height: 14),
              _buildProfileFormCard(),
              const SizedBox(height: 14),
              _buildActionCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryOrange,
            AppTheme.primaryOrange.withOpacity(0.82),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: AppTheme.softShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white,
            child: Text(
              _displayName.isEmpty ? 'U' : _displayName[0].toUpperCase(),
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryOrange,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _emailController.text.trim().isEmpty
                      ? 'Update your profile details'
                      : _emailController.text.trim(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                if (_isLoading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'Customer Account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileFormCard() {
    final cleanInputTheme = Theme.of(context).inputDecorationTheme.copyWith(
      filled: true,
      fillColor: AppTheme.pageBg,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: const OutlineInputBorder(borderSide: BorderSide.none),
      enabledBorder: const OutlineInputBorder(borderSide: BorderSide.none),
      focusedBorder: const OutlineInputBorder(borderSide: BorderSide.none),
      errorBorder: const OutlineInputBorder(borderSide: BorderSide.none),
      focusedErrorBorder: const OutlineInputBorder(borderSide: BorderSide.none),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.softShadow,
      ),
      child: Theme(
        data: Theme.of(context).copyWith(inputDecorationTheme: cleanInputTheme),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  'Personal Information',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                TextButton(
                  onPressed: _openEditPersonalInfoPage,
                  style: TextButton.styleFrom(
                    minimumSize: const Size(0, 32),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    foregroundColor: AppTheme.primaryOrange,
                  ),
                  child: const Text(
                    'Edit',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Manage your personal and address information.',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppTheme.normalText),
            ),
            const SizedBox(height: 14),
            _profileValueLine(title: 'Full Name', value: _nameController.text),
            const SizedBox(height: 10),
            _profileValueLine(title: 'Email', value: _emailController.text),
            const SizedBox(height: 10),
            _profileValueLine(title: 'Phone', value: _phoneController.text),
            const SizedBox(height: 12),
            _buildAddressPreview(),
          ],
        ),
      ),
    );
  }

  Widget _profileValueLine({required String title, required String value}) {
    final cleanValue = value.trim();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: AppTheme.pageBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: AppTheme.normalText),
          ),
          const SizedBox(height: 4),
          Text(
            cleanValue.isEmpty ? 'Not set' : cleanValue,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.softShadow,
      ),
      child: Column(
        children: [
          _actionTile(
            icon: Icons.lock_outline,
            title: 'Change Password',
            subtitle: 'Update your account security',
            onTap: () => Navigator.of(context).pushNamed('/change-password'),
          ),

          _divider(),
          _actionTile(
            icon: Icons.logout,
            title: 'Logout',
            subtitle: 'Sign out of your account',
            titleColor: AppTheme.errorRed,
            onTap: _logout,
          ),
        ],
      ),
    );
  }

  Widget _buildAddressPreview() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.pageBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Addresses',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
              const Spacer(),
              TextButton(
                onPressed: _openEditAddressPage,
                style: TextButton.styleFrom(
                  minimumSize: const Size(0, 32),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  foregroundColor: AppTheme.primaryOrange,
                ),
                child: const Text(
                  'Edit',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _addressLine(
            title: 'Billing Address',
            value:
                '${_billingStreet1Controller.text}, ${_billingStreet2Controller.text}, ${_billingCityController.text}, ${_billingStateController.text}, ${_billingCountryController.text} - ${_billingZipController.text}'
                    .replaceAll(', ,', ',')
                    .trim(),
          ),
          const SizedBox(height: 8),
          _addressLine(
            title: 'Shipping Address',
            value:
                '${_shippingStreet1Controller.text}, ${_shippingStreet2Controller.text}, ${_shippingCityController.text}, ${_shippingStateController.text}, ${_shippingCountryController.text} - ${_shippingZipController.text}'
                    .replaceAll(', ,', ',')
                    .trim(),
          ),
        ],
      ),
    );
  }

  Widget _addressLine({required String title, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
        const SizedBox(height: 4),
        Text(
          value.replaceAll(RegExp(r'(^[\s,\-]+|[\s,\-]+$)'), '').isEmpty
              ? 'Not set'
              : value.replaceAll(RegExp(r'(^[\s,\-]+|[\s,\-]+$)'), ''),
          style: const TextStyle(color: AppTheme.normalText),
        ),
      ],
    );
  }

  Widget _actionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? titleColor,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppTheme.primaryOrange.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppTheme.primaryOrange),
      ),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w600, color: titleColor),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget _divider() {
    return const Divider(height: 0, indent: 14, endIndent: 14);
  }
}
