import 'package:flutter/material.dart';
import '../../navigation/main_navigation.dart';
import '../../styles/auth_styles.dart';
import '../../../core/services/auth_service.dart';
import '../../../data/models/user_model.dart';
import '../../widgets/auth_widgets/login_form_widget.dart';
import '../../widgets/auth_widgets/register_dialog_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<LoginFormWidgetState> _formKey =
      GlobalKey<LoginFormWidgetState>();
  bool _isLoading = false;

  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _checkExistingSession();
  }

  Future<void> _checkExistingSession() async {
    bool isLoggedIn = await _authService.isLoggedIn();
    if (isLoggedIn && mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavigation()),
      );
    }
  }

  Future<void> _login() async {
    final formWidget = _formKey.currentState!;
    if (formWidget.formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        User? user = await _authService.login(
          formWidget.usernameController.text,
          formWidget.passwordController.text,
        );

        if (user != null && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            AuthStyles.getSuccessSnackBar(
                '${AuthStyles.welcomeMessage}, ${user.name}!'),
          );

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainNavigation()),
          );
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              AuthStyles.getErrorSnackBar(AuthStyles.loginErrorMessage),
            );
          }
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            AuthStyles.getErrorSnackBar('Terjadi kesalahan: ${e.toString()}'),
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

  void _showRegisterDialog() {
    showDialog(
      context: context,
      builder: (context) => const RegisterDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthStyles.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AuthStyles.defaultPadding),
            child: LoginFormWidget(
              key: _formKey,
              onLogin: _login,
              onRegister: _showRegisterDialog,
              isLoading: _isLoading,
            ),
          ),
        ),
      ),
    );
  }
}
