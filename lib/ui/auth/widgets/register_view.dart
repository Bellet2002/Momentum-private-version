import 'package:flutter/material.dart';
import 'package:momentum/ui/auth/view_models/auth_viewmodel.dart';

class RegisterScreen extends StatelessWidget {
  final AuthViewModel viewModel;

  const RegisterScreen({
    super.key,
    required this.viewModel,
    });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: RegisterView(viewModel: viewModel),
      ),
    );
  }
}

class RegisterView extends StatefulWidget {
  final AuthViewModel viewModel;

  const RegisterView({
    super.key,
    required this.viewModel,
    });

  @override
  State<StatefulWidget> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();

  String email = '';
  String password = '';
  String name = '';

  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
  final passwordRegex = RegExp(r'^.{6,}$');

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              name = value;
            },
            validator: (value) {
              if (value == null || value.isEmpty) return 'Name is required';
              return null;
            },
          ),

          const SizedBox(height: 10),

          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              email = value;
            },
            validator: (value) {
              if (value == null || value.isEmpty) return 'Email is required';
              if (!emailRegex.hasMatch(value)) return 'Not valid email format';
              return null;
            },
          ),

          const SizedBox(height: 10),

          TextFormField(
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Password',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              password = value;
            },
            validator: (value) {
              if (value == null || value.isEmpty) return 'Password is required';
              if (!passwordRegex.hasMatch(value)) return 'Password must be at least 6 characters';
              return null;
            }
          ),

          const SizedBox(height: 10),

          TextFormField(
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Repeat the password',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value != password) return 'Passwords must match';
              return null;
            },
          ),

          const SizedBox(height: 24),

          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                widget.viewModel.register(email, password, name);
                print("Registered user and logged in, Email: $email, Password: $password");
              }
            },
            child: const Text('Register'),
          ),
          if (widget.viewModel.errorMessage != null)
            Text(
              widget.viewModel.errorMessage!,
              style: TextStyle(color: Colors.red),
          ),
        ]
      ),
    );
  }
}