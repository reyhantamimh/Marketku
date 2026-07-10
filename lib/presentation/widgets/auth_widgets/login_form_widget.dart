import 'package:flutter/material.dart';
import '../../styles/auth_styles.dart';

class LoginFormWidget extends StatefulWidget {
  final VoidCallback onLogin;
  final VoidCallback onRegister;
  final bool isLoading;

  const LoginFormWidget({
    super.key,
    required this.onLogin,
    required this.onRegister,
    required this.isLoading,
  });

  @override
  State<LoginFormWidget> createState() => LoginFormWidgetState();
}

// Remove the underscore to make it public
class LoginFormWidgetState extends State<LoginFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Public getters to access controllers and form key
  TextEditingController get usernameController => _usernameController;
  TextEditingController get passwordController => _passwordController;
  GlobalKey<FormState> get formKey => _formKey;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: AuthStyles.topSpacing),
          _buildLogo(),
          const SizedBox(height: AuthStyles.largeSpacing + 10),
          _buildTitle(),
          const SizedBox(height: AuthStyles.smallSpacing),
          _buildSubtitle(),
          const SizedBox(height: AuthStyles.bottomSpacing),
          _buildUsernameField(),
          const SizedBox(height: AuthStyles.largeSpacing),
          _buildPasswordField(),
          const SizedBox(height: AuthStyles.extraLargeSpacing),
          _buildLoginButton(),
          const SizedBox(height: AuthStyles.largeSpacing),
          _buildRegisterLink(),
          const SizedBox(height: AuthStyles.extraLargeSpacing),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      height: AuthStyles.logoSize,
      width: AuthStyles.logoSize,
      decoration: AuthStyles.logoDecoration,
      child: const Icon(
        Icons.store,
        size: AuthStyles.iconSize,
        color: AuthStyles.whiteColor,
      ),
    );
  }

  Widget _buildTitle() {
    return const Text(
      AuthStyles.appTitle,
      style: AuthStyles.titleStyle,
    );
  }

  Widget _buildSubtitle() {
    return const Text(
      AuthStyles.loginSubtitle,
      style: AuthStyles.subtitleStyle,
    );
  }

  Widget _buildUsernameField() {
    return TextFormField(
      controller: _usernameController,
      decoration: AuthStyles.getInputDecoration(
        labelText: 'Username',
        hintText: 'Masukkan username',
        prefixIcon: Icons.person_outline,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return AuthStyles.usernameRequiredError;
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: !_isPasswordVisible,
      decoration: AuthStyles.getInputDecoration(
        labelText: 'Password',
        hintText: 'Masukkan password',
        prefixIcon: Icons.lock_outline,
        suffixIcon: IconButton(
          icon: Icon(
            _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              _isPasswordVisible = !_isPasswordVisible;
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
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: AuthStyles.buttonHeight,
      child: ElevatedButton(
        onPressed: widget.isLoading ? null : widget.onLogin,
        style: AuthStyles.primaryButtonStyle,
        child: widget.isLoading
            ? AuthStyles.loadingWidget
            : const Text('Masuk', style: AuthStyles.buttonTextStyle),
      ),
    );
  }

  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Belum punya akun? ', style: AuthStyles.greyTextStyle),
        GestureDetector(
          onTap: widget.onRegister,
          child: const Text('Daftar di sini', style: AuthStyles.linkTextStyle),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return const Text(
      AuthStyles.footerText,
      style: AuthStyles.footerTextStyle,
    );
  }
}