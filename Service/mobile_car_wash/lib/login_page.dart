import 'package:flutter/material.dart';
import 'package:mobile_car_wash/main_tab_page';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

enum UserType { technician, customer }

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailOrMobileController =
    TextEditingController(text: 'testuser@example.com'); // 👈 default value

final TextEditingController _passwordController =
    TextEditingController(text: 'password123'); // 👈 default value
  UserType _selectedUserType = UserType.customer;

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      final emailOrMobile = _emailOrMobileController.text;
      final password = _passwordController.text;
      final userType = _selectedUserType == UserType.technician ? 'Technician' : 'Customer';

      // TODO: Implement your login logic here
      print('Logging in as $userType: $emailOrMobile | Password: $password');
      Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const MainTabPage()),
);
    }
  }

  void _handleForgotPassword() {
    // TODO: Navigate to forgot password page or show dialog
    print("Forgot password clicked");
  }

  @override
  void dispose() {
    _emailOrMobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // User Type Selection
              const Text(
                'Login as:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                Expanded(
                    child: RadioListTile<UserType>(
                      title: const Text('Customer',style: TextStyle(fontSize: 14)),
                      value: UserType.customer,
                      groupValue: _selectedUserType,
                      onChanged: (value) {
                        setState(() {
                          _selectedUserType = value!;
                        });
                      },
                    ),
                  ),
              Expanded(
                    child: RadioListTile<UserType>(
                      title: const Text('Technician', style: TextStyle(fontSize: 14)),
                      value: UserType.technician,
                      groupValue: _selectedUserType,
                      onChanged: (value) {
                        setState(() {
                          _selectedUserType = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Email or Mobile Input
              TextFormField(
                controller: _emailOrMobileController,
                decoration: const InputDecoration(
                  labelText: 'Email or Mobile Number',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter email or mobile number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Password Input
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),

              // Forgot Password Button
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _handleForgotPassword,
                  child: const Text('Forgot Password?'),
                ),
              ),

              const SizedBox(height: 10),

              // Login Button
              ElevatedButton(
                onPressed: _handleLogin,
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
