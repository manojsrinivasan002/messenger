import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:messenger/core/service/firebase/auth%20service/auth_service.dart';
import 'package:messenger/core/utility/app_filled_btn.dart';
import 'package:messenger/core/utility/app_spacing.dart';
import 'package:messenger/core/utility/app_textfield.dart';

class RegisterScreen extends StatefulWidget {
  final void Function()? onPressed;
  const RegisterScreen({super.key, this.onPressed});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  final AuthService _authService = AuthService();

  final TextEditingController _mailController = TextEditingController();
  final FocusNode _mailFn = FocusNode();
  final TextEditingController _passController = TextEditingController();
  final FocusNode _passFn = FocusNode();
  final TextEditingController _userNameController = TextEditingController();
  final FocusNode _userNameFn = FocusNode();

  @override
  void dispose() {
    _mailController.dispose();
    _mailFn.dispose();
    _passController.dispose();
    _passFn.dispose();
    _userNameController.dispose();
    _userNameFn.dispose();
    super.dispose();
  }

  String? _emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? _passValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }

  String? _userNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a user name';
    }
    return null;
  }

  void registerUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await _authService.registerWithEmailAndPassword(
        _mailController.text.trim(),
        _passController.text.trim(),
        _userNameController.text.trim(),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.1),
          child: SingleChildScrollView(
            child: Center(
              child: Column(
                children: [
                  SvgPicture.asset('lib/core/assets/images/m_logo.svg', height: size.height * 0.07),
                  SizedBox(height: AppSpacing.l),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Text("Create a new account.", style: text.titleSmall),
                        SizedBox(height: AppSpacing.m),

                        AppTextfield(
                          prefixIcon: Icon(Icons.person),
                          hintText: "User name",
                          keyboardType: TextInputType.name,
                          controller: _userNameController,
                          focusNode: _userNameFn,
                          onTapOutside: (p0) {
                            _userNameFn.unfocus();
                          },
                          validator: _userNameValidator,
                          obscureText: false,
                        ),
                        SizedBox(height: AppSpacing.s),
                        AppTextfield(
                          prefixIcon: Icon(Icons.email_outlined),
                          hintText: "Email",
                          keyboardType: TextInputType.emailAddress,
                          controller: _mailController,
                          focusNode: _mailFn,
                          onTapOutside: (p0) {
                            _mailFn.unfocus();
                          },
                          validator: _emailValidator,
                        ),
                        SizedBox(height: AppSpacing.s),
                        AppTextfield(
                          prefixIcon: Icon(Icons.lock_outline),
                          hintText: "Password",
                          keyboardType: TextInputType.visiblePassword,
                          controller: _passController,
                          focusNode: _passFn,
                          onTapOutside: (p0) {
                            _passFn.unfocus();
                          },

                          validator: _passValidator,
                          obscureText: true,
                        ),

                        SizedBox(height: AppSpacing.m),
                        AppFilledBtn(
                          onPressed: _isLoading ? null : registerUser,
                          child: _isLoading
                              ? SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Text("Register"),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account?"),
                      TextButton(onPressed: widget.onPressed, child: Text("Login")),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
