import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:posts_app/core/validators.dart';
import 'package:posts_app/screens/posts_screen.dart';
import 'package:posts_app/screens/widgets/form_field_widget.dart';

final isLoadingProvider = StateProvider<bool>((ref) => false);

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final validator = Validators();

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _nameValid = false;
  bool _emailValid = false;
  bool _phoneValid = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  bool get _isFormValid => _nameValid && _emailValid && _phoneValid;

  void _updateValidation() {
    setState(() {
      _nameValid = validator.validateName(_nameController.text) == null;
      _emailValid = validator.validateEmail(_emailController.text) == null;
      _phoneValid = validator.validatePhone(_phoneController.text) == null;
    });
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate() && _isFormValid) {
      ref.read(isLoadingProvider.notifier).state = true;

      await Future.delayed(Duration(seconds: 2));

      ref.read(isLoadingProvider.notifier).state = false;

      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Success'),
            content: Text('Go to Posts?'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (context) => PostsScreen()));
                },
                child: Text('OK'),
              ),
            ],
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(isLoadingProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              FormFieldWidget(
                controller: _nameController,
                label: 'Name',
                prefixIcon: Icons.person,
                isValid: _nameValid,
                validator: validator.validateName,
                onChanged: (_) => _updateValidation(),
              ),
              FormFieldWidget(
                controller: _emailController,
                label: 'Email',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                isValid: _emailValid,
                validator: validator.validateEmail,
                onChanged: (_) => _updateValidation(),
              ),
              FormFieldWidget(
                controller: _phoneController,
                label: 'Phone',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                isValid: _phoneValid,
                validator: validator.validatePhone,
                onChanged: (_) => _updateValidation(),
              ),
              ElevatedButton(
                onPressed: _isFormValid && !isLoading ? _submitForm : null,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text('Sign In'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
