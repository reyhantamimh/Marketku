import 'package:flutter/material.dart';
import '../../styles/auth_styles.dart';
import '../../../core/services/auth_service.dart';

class RegisterDialog extends StatefulWidget {
  const RegisterDialog({super.key});

  @override
  State<RegisterDialog> createState() => _RegisterDialogState();
}

class _RegisterDialogState extends State<RegisterDialog> {
  final _registerFormKey = GlobalKey<FormState>();
  final _registerUsernameController = TextEditingController();
  final _registerPasswordController = TextEditingController();
  final _registerNameController = TextEditingController();
  bool _isRegisterPasswordVisible = false;
  bool _isLoading = false;

  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _registerUsernameController.dispose();
    _registerPasswordController.dispose();
    _registerNameController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (_registerFormKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        bool success = await _authService.register(
          _registerUsernameController.text,
          _registerPasswordController.text,
          _registerNameController.text,
        );

        if (success && mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            AuthStyles.getSuccessSnackBar(AuthStyles.registrationSuccessMessage),
          );
        }
      } catch (e) {
        if (mounted) {
          String errorMessage = e.toString().contains('Username already exists')
              ? AuthStyles.usernameExistsError
              : '${AuthStyles.registrationFailedError}: ${e.toString()}';

          ScaffoldMessenger.of(context).showSnackBar(
            AuthStyles.getErrorSnackBar(errorMessage),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AuthStyles.registerTitle, style: AuthStyles.dialogTitleStyle),
      content: Form(
        key: _registerFormKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _registerNameController,
                decoration: AuthStyles.getInputDecoration(
                  labelText: 'Nama',
                  hintText: 'Masukkan nama lengkap',
                  prefixIcon: Icons.person,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AuthStyles.dialogSpacing),
              TextFormField(
                controller: _registerUsernameController,
                decoration: AuthStyles.getInputDecoration(
                  labelText: 'Username',
                  hintText: 'Masukkan username',
                  prefixIcon: Icons.person_outline,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AuthStyles.usernameRequiredError;
                  }
                  if (value.length < 3) {
                    return AuthStyles.usernameMinLengthError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: AuthStyles.dialogSpacing),
              TextFormField(
                controller: _registerPasswordController,
                obscureText: !_isRegisterPasswordVisible,
                decoration: AuthStyles.getInputDecoration(
                  labelText: 'Password',
                  hintText: 'Masukkan password',
                  prefixIcon: Icons.lock_outline,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isRegisterPasswordVisible
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _isRegisterPasswordVisible = !_isRegisterPasswordVisible;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AuthStyles.passwordRequiredError;
                  }
                  if (value.length < 6) {
                    return AuthStyles.passwordMinLengthError;
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          style: AuthStyles.secondaryButtonStyle,
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _handleRegister,
          style: AuthStyles.primaryButtonStyle,
          child: _isLoading 
            ? AuthStyles.loadingWidget 
            : const Text('Daftar'),
        ),
      ],
    );
  }
}